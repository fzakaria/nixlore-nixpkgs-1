From: "iwanb" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DuckDB Extensions
Date: Sat, 14 Jun 2025 12:58:19 +0000
Message-ID: <370630.c2972749016@nixpkgs.nixlore.dev>
In-Reply-To: <370630@nixpkgs.nixlore.dev>
References: <370630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370630#issuecomment-2972749016
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked a bit into it, I could build the UI extension like this:
```
{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  ninja,
  openssl,
  python3,
  git,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "duckdb-ui";
  version = "0-unstable-2024-06-04";

  src = fetchFromGitHub {
    owner = "duckdb";
    repo = "duckdb-ui";
    rev = "c6f57c2f9cd23943ccf78321371790a8eb59820c";
    hash = "sha256-k6FuEWFwAT9rwrDjWRJ7eoW8sLeAJ64X1lcFB+2HGDY=";
    # Build currently requires git
    leaveDotGit = true;
    fetchSubmodules = true;
  };

  nativeBuildInputs = [
    cmake
    ninja
    python3
    git
  ];
  buildInputs =
    [ openssl ];

  dontUseCmakeConfigure = true;
  dontUseNinjaBuild = true;
  dontUseNinjaInstall = true;
  dontUseNinjaCheck = true;

  doInstallCheck = false;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/extension/ui
    cp build/release/extension/ui/*.duckdb_extension $out/extension/ui/
    runHook postInstall
  '';
})
```

It works but it [re-builds duckdb](https://github.com/duckdb/extension-template/?tab=readme-ov-file#tips-for-speedy-builds) so it's quite slow (and wasteful). Maybe one way to solve that would be to add an extra output to duckdb which has the intermediary build files (or possibly ccache files), so that it can be reused when building the extension.

Some other things that would be good to solve:
- avoid the extra copy of the duckdb source
- the duckdb source has to match exactly the one used by the extension submodule
- the extension is not signed so you need to run with duckdb -unsigned
- need to give the full path to the extension

I'm thinking it could make sense to have a `duckdb.buildExtension` helper which would the right things to build an extension which follows [the template](https://github.com/duckdb/extension-template), and then a `duckdb.withExtensions` to avoid the signing and needing to pass the full path problems.

EDIT dumping some ideas for duckdb.withExtensions:

- there is a [extension_directory](https://duckdb.org/docs/stable/configuration/overview) configuration option that could be used
- to get the right structure for that directory, at build time you can run this in duckdb itself:
```
# Replace with $out
SET extension_directory = "/tmp/duckdb-test";
INSTALL 'build/release/extension/ui/ui.duckdb_extension';
```
- a wrapper could use the [-init](https://duckdb.org/docs/stable/clients/cli/arguments) argument to preconfigure the extension directory
  - would not work for the APIs though, ideally you'd recompile with a different default path, but it's of course not great to have to recompile, probably best to see with upstream
