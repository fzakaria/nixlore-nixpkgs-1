From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grafana: cross-compilation x86-64 -> aarch64 fails
Date: Fri, 30 May 2025 15:48:40 +0000
Message-ID: <412386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412386
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

In 25.05 grafana cross compilation for aarch64 (raspberry pi 4) fails (see log output).

### Steps to reproduce

- `nix build .#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.grafana`

### Expected behaviour

package grafana cross-compiles succesfully

### Screenshots

_No response_

### Relevant log output
```console
$ nix build .#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.grafana
error: builder for '/nix/store/zx81xjx562qxv2fgwqy802hf6xmr7sdl-offline-aarch64-unknown-linux-gnu.drv' failed with exit code 126;
       last 10 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/1abbyqx77rwkvwjppz12xmvpw0x082il-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > /nix/store/ri6vnprxj30d0rd233q8kjck7hfnf2l2-stdenv-linux/setup: line 1765: /nix/store/qpgxlfx062hrapprm04bcza7s6x02fyk-yarn-berry-4-fetcher-aarch64-unknown-linux-gnu-1.2.3/bin/yarn-berry-fetcher: cannot execute binary file: Exec format error
       For full logs, run:
         nix log /nix/store/zx81xjx562qxv2fgwqy802hf6xmr7sdl-offline-aarch64-unknown-linux-gnu.drv
error: 1 dependencies of derivation '/nix/store/nbwcljl5ady4h89ys4qp7sw7212p1gn2-grafana-aarch64-unknown-linux-gnu-12.0.0+security-01.drv' failed to build
```
### Additional context

Possible fix, may contain mistakes.

[ nixpkgs ]$ git diff
```diff
diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index 078f48f7233a..f29d90f89efe 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -14,6 +14,7 @@
   nixosTests,
   xcbuild,
   faketty,
+  buildPackages,
 }:
 
 let
@@ -65,7 +66,7 @@ buildGoModule rec {
   };
 
   missingHashes = ./missing-hashes.json;
-  offlineCache = yarn-berry_4.fetchYarnBerryDeps {
+  offlineCache = buildPackages.yarn-berry_4.fetchYarnBerryDeps {
     inherit src missingHashes;
     hash = "sha256-yLrGllct+AGG/u/E2iX2gog1d/iKNfkYu6GV6Pw6nuc=";
   };
@@ -86,8 +87,8 @@ buildGoModule rec {
     # required to run old node-gyp
     (python3.withPackages (ps: [ ps.distutils ]))
     faketty
-    yarn-berry_4
-    yarn-berry_4.yarnBerryConfigHook
+    buildPackages.yarn-berry_4
+    buildPackages.yarn-berry_4.yarnBerryConfigHook
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuild.xcbuild ];
 
   # We have to remove this setupHook, otherwise it also runs in the `goModules`
@@ -95,7 +96,7 @@ buildGoModule rec {
   overrideModAttrs = (
     old: {
       nativeBuildInputs = lib.filter (
-        x: lib.getName x != (lib.getName yarn-berry_4.yarnBerryConfigHook)
+        x: lib.getName x != (lib.getName buildPackages.yarn-berry_4.yarnBerryConfigHook)
       ) old.nativeBuildInputs;
     }
   );

```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250526.7848cd8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/2d4cws3k4ypb9kvln8qh8ikpd5j5r89l-source`

### Notify maintainers

-  @offline
- @fpletz
- @willibutz
- @globin
- @ma27
- @Frostman

cc yarn-berry maintainers @ryota-ka @pyrox0 @DimitarNestorov

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412386
