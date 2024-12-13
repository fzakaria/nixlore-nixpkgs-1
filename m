From: "Hugh O'Brien" <github@hughobrien.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] redumper: 651 -> 655
Date: Fri, 13 Dec 2024 04:51:22 +0000
Message-ID: <364796.patch.102c98bcd4e5@nixpkgs.nixlore.dev>
In-Reply-To: <364796@nixpkgs.nixlore.dev>
References: <364796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364796/commits/102c98bcd4e5ea31129ad9740610690e8f10f1ba
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redumper/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
index 032e25aafba0..8ba728182df5 100644
--- a/pkgs/by-name/re/redumper/package.nix
+++ b/pkgs/by-name/re/redumper/package.nix
@@ -6,15 +6,16 @@
   llvmPackages,
 }:
 
+# redumper is using C++ modules, this requires latest C++20 compiler and build tools
 llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {
   pname = "redumper";
-  version = "651";
+  version = "655";
 
   src = fetchFromGitHub {
     owner = "superg";
     repo = "redumper";
-    tag = "build_${finalAttrs.version}";
-    hash = "sha256-fnc4d1B7Ubu2IMHPDBXzrK0BWeCmPG/c03MEwxgKwxY=";
+    tag = "b${finalAttrs.version}";
+    hash = "sha256-z/T/CJEBXE8mwOAtnjB5bVkIuu0tJtwfn8Y2tTnFAfw=";
   };
 
   nativeBuildInputs = [
@@ -42,5 +43,6 @@ llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ hughobrien ];
     platforms = lib.platforms.linux;
+    mainProgram = "redumper";
   };
 })
