From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lgogdownloader: disable GUI by default
Date: Sat, 05 Apr 2025 11:26:36 +0000
Message-ID: <396299.patch.32bbac980c12@nixpkgs.nixlore.dev>
In-Reply-To: <396299@nixpkgs.nixlore.dev>
References: <396299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396299/commits/32bbac980c125e4c6ce32f52c055c7c56abd5987
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Set the `enableGui` option to `false` by default to disable the GUI.
- Provide a `lgogdownloader-gui` package with GUI enabled

BREAKING CHANGE: Users who previously relied on the GUI will now need to explicitly enable it.
---
 pkgs/by-name/lg/lgogdownloader/package.nix | 2 +-
 pkgs/top-level/all-packages.nix            | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lg/lgogdownloader/package.nix b/pkgs/by-name/lg/lgogdownloader/package.nix
index 3a21661f4ee7..fadb4f0bff61 100644
--- a/pkgs/by-name/lg/lgogdownloader/package.nix
+++ b/pkgs/by-name/lg/lgogdownloader/package.nix
@@ -16,7 +16,7 @@
   libsForQt5,
   testers,
 
-  enableGui ? true,
+  enableGui ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f9dad965964..4240be550073 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2259,6 +2259,8 @@ with pkgs;
 
   lexicon = with python3Packages; toPythonApplication dns-lexicon;
 
+  lgogdownloader-gui = callPackage ../by-name/lg/lgogdownloader/package.nix { enableGui = true; };
+
   # Less secure variant of lowdown for use inside Nix builds.
   lowdown-unsandboxed = lowdown.override {
     enableDarwinSandbox = false;
