From: "Nathan Regner" <nathanregner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prettier: fix ENOENT if node isn't on the user's path
Date: Thu, 20 Feb 2025 01:10:12 +0000
Message-ID: <383524.patch.450078d52e1f@nixpkgs.nixlore.dev>
In-Reply-To: <383524@nixpkgs.nixlore.dev>
References: <383524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383524/commits/450078d52e1fb3a56f9e9f4ca82e120316def168
X-GitHub-Login: nathanregner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettierd/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/pr/prettierd/package.nix b/pkgs/by-name/pr/prettierd/package.nix
index a5c546399e5e..58e6dcb6e38b 100644
--- a/pkgs/by-name/pr/prettierd/package.nix
+++ b/pkgs/by-name/pr/prettierd/package.nix
@@ -7,6 +7,8 @@
   yarnBuildHook,
   yarnInstallHook,
   nodejs,
+  nix-update-script,
+  runCommand,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,6 +36,26 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
   ];
 
+  # launch the daemon with the same node version used to run the CLI
+  # fixes "Error: spawn node ENOENT" if node isn't available on the user's path
+  postInstall = ''
+    wrapProgram $out/bin/prettierd \
+      --prefix PATH : ${lib.makeBinPath [ nodejs ]}
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+
+    tests = lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
+      format =
+        runCommand "prettierd-format-file-test" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
+          ''
+            export HOME=$(mktemp -d)
+            prettierd ${finalAttrs.src}/package.json < ${finalAttrs.src}/package.json > $out
+          '';
+    };
+  };
+
   meta = {
     mainProgram = "prettierd";
     description = "Prettier, as a daemon, for improved formatting speed";
