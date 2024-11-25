From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] topiary: add version check hook
Date: Mon, 25 Nov 2024 22:43:39 +0000
Message-ID: <359145.patch.e2f871cc5b3b@nixpkgs.nixlore.dev>
In-Reply-To: <359145@nixpkgs.nixlore.dev>
References: <359145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359145/commits/e2f871cc5b3b35dc4c513a2cb1488e2a460d30f6
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/topiary/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/to/topiary/package.nix b/pkgs/by-name/to/topiary/package.nix
index ed89a05309dd..f8bba2cf257b 100644
--- a/pkgs/by-name/to/topiary/package.nix
+++ b/pkgs/by-name/to/topiary/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   iconv,
   installShellFiles,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -20,6 +21,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   nativeBuildInputs = [ installShellFiles ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   useFetchCargoVendor = true;
   cargoHash = "sha256-bk5993v0wn/emzJKvxaPBYjqCmP0BpOuFMga7ZOyqXg=";
@@ -65,6 +67,9 @@ rustPlatform.buildRustPackage rec {
         --zsh <($out/bin/topiary completion zsh)
     '';
 
+  doInstallCheck = true;
+  versionCheckProgramArg = [ "--version" ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
