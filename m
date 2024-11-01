From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Investigating the behaviour of dependency fetchers and builders that use them
Date: Fri, 01 Nov 2024 18:06:05 +0000
Message-ID: <352941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352941
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue lists the behaviour of some of the fetchers provided by nixpkgs and the hooks/builders that use them.

Ideally, we would make some of these things more consistent, e.g. output naming, phases

It would be good if we could reach some consensus about how to structure similar things added in the future

## Fetchers

| fetcher                                | name                                                                                                                | type                                          |
| -------------------------------------- | ------------------------------------------------------------------------------------------------------------------- | --------------------------------------------- |
| `fetchNpmDeps`                         | 1. `${name}`
2. `"npm-deps"`                                                                                    | FOD                                           |
| `fetchYarnDeps`                        | 1. `${name}`
2. `"offline"`                                                                                      | FOD                                           |
| `pnpm.fetchDeps`                       | 1.`${pname}-pnpm-deps"`                                                                                             | FOD                                           |
| `rustPlatform.`
`fetchCargoTarball` | 1. `"${pname}-${version}-vendor.tar.gz"`
2. `"${name}-vendor.tar.gz"`
3. `"cargo-deps-vendor.tar.gz"`         | FOD                                           |
| `rustPlatform.`
`importCargoLock`   | 1. `"cargo-vendor-dir"`                                                                                             | lockfile import
(vendored)                 |
| `fetchMixDeps`                         | not constructed explicitly
docs recommend: `"mix-deps-${pname}-${version}"`                                      | FOD                                           |
| internal:
`buildGoModule`           | 1. `"${name}-go-modules"`
2. `"${pname}-${version}-go-modules"`                                                  | FOD                                           |
| internal:
`maven.buildMavenPackage` | 1. `"${pname}-${version}-maven-deps"`                                                                               | FOD                                           |
| `gradle.fetchDeps`                     | 1. `${pname}-deps`
2. `${name}-deps`                                                                             | lockfile import
(generated lockfile)       |
| `pub2nix.*`                            | creates `*-package-config.json`
which contains package resolutions for `dart`/`flutter`
which the hook copies | lockfile import
(vendored, but yaml->json) |
|                                        |                                                                                                                     |                                               |

## Consumers

| hook                                                 | phase                              | attr                                      | fetcher                                                                              | builder/wrapper                                     | wrapper hash attr |
| ---------------------------------------------------- | ---------------------------------- | ----------------------------------------- | ------------------------------------------------------------------------------------ | --------------------------------------------------- | ----------------- |
| `npmHooks.`
`npmConfigHook`                       | `postPatch`                        | `npmDeps`                                 | `fetchNpmDeps`                                                                       | `buildNpmPackage`                                   | `npmDepsHash`     |
| `yarnConfigHook`                                     | `postConfigure`                    | `offlineCache`                            | `fetchYarnDeps`                                                                      | N/A                                                 | N/A               |
| `pnpm.configHook`                                    | `postConfigure`                    | `pnpmDeps`                                | `pnpm.fetchDeps`                                                                     | N/A                                                 | N/A               |
| `rustPlatform.`
`cargoSetupHook`                  | `postUnpack`
and
`postPatch` | `cargoDeps`                               | `rustPlatform.`
`fetchCargoTarball`
or
`rustPlatform.`
`importCargoLock` | `rustPlatform.`
`buildRustPackage`               | `cargoHash`       |
| N/A                                                  | ~`postUnpack`                      | `mixFodDeps` (nix)                        | `fetchMixDeps`                                                                       | `beamPackages.`
`mixRelease`                     | N/A               |
| N/A                                                  | ~`configurePhase`                  | `goModules`                               | internal
                                                                         | `buildGoModule`                                     | `vendorHash`      |
| N/A                                                  | ~`buildPhase`                      | `fetchedMavenDeps`                        | internal
                                                                         | `maven.`
`buildMavenPackage`                     | `mvnHash`         |
| `gradle`+`mitm-cache.setupHook`                      | `preConfigure`                     | `mitmCache`                               | `gradle.fetchDeps`                                                                   | N/A                                                 | N/A               |
| `dartHooks.dartConfigHook`
(only used internally) | `postConfigure`                    | `packageConfig`
(only used internally) | `pub2nix.*`
(only used internally)                                                | `buildDartApplication`
`buildFlutterApplication` | N/A               |
|                                                      |                                    |                                           |                                                                                      |                                                     |                   |

---

(The thing I'm the least happy with is `buildGoModule` not being hook-based)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352941
