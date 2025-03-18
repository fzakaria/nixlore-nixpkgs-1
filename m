From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-cli: disable version check for now
Date: Tue, 18 Mar 2025 01:22:10 +0000
Message-ID: <390826.patch.df84303e0950@nixpkgs.nixlore.dev>
In-Reply-To: <390826@nixpkgs.nixlore.dev>
References: <390826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390826/commits/df84303e09503aac6fe14e99924deece08f055fb
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/st/stalwart-cli/package.nix b/pkgs/by-name/st/stalwart-cli/package.nix
index 4ae1fa96e587..2c62a019283c 100644
--- a/pkgs/by-name/st/stalwart-cli/package.nix
+++ b/pkgs/by-name/st/stalwart-cli/package.nix
@@ -22,6 +22,9 @@ rustPlatform.buildRustPackage {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = [ "--version" ];
 
+  # Prerelease reports incorrect version
+  dontVersionCheck = true;
+
   meta = {
     inherit (stalwart-mail.meta) license homepage changelog;
     description = "Stalwart Mail Server CLI";
