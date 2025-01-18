From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cargo-make: add versionCheckHook
Date: Sat, 18 Jan 2025 16:43:39 +0000
Message-ID: <374845.patch.901aa054a8a3@nixpkgs.nixlore.dev>
In-Reply-To: <374845@nixpkgs.nixlore.dev>
References: <374845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374845/commits/901aa054a8a30f41fa5418b3198c0bb08315643a
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prefer makers rather than cargo-make(mainProgram),
because of it made following error

```
> `cliparser::types::ParserError` error. InvalidCommandLine("Command does not match spec, command line: [\"cargo-make\", \"make --version\"]")
```

versionCheckProgramArg might not acutually handled list
---
 pkgs/by-name/ca/cargo-make/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-make/package.nix b/pkgs/by-name/ca/cargo-make/package.nix
index e401f4040e28..702e7554ea64 100644
--- a/pkgs/by-name/ca/cargo-make/package.nix
+++ b/pkgs/by-name/ca/cargo-make/package.nix
@@ -8,6 +8,7 @@
   openssl,
   stdenv,
   darwin,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -48,6 +49,13 @@ rustPlatform.buildRustPackage rec {
   #   https://travis-ci.org/sagiegurari/cargo-make
   doCheck = false;
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/makers";
+  versionCheckProgramArg = [ "--version" ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
