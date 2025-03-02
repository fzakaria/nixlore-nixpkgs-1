From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swayws: 1.2.0 -> 1.3.0
Date: Sun, 02 Mar 2025 13:44:15 +0000
Message-ID: <386382.patch.31104f427e0e@nixpkgs.nixlore.dev>
In-Reply-To: <386382@nixpkgs.nixlore.dev>
References: <386382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386382/commits/31104f427e0e069e1f70cafaf60e3796418b6167
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swayws/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sw/swayws/package.nix b/pkgs/by-name/sw/swayws/package.nix
index 0923d3b65ce9..ce2ef2e9d7d9 100644
--- a/pkgs/by-name/sw/swayws/package.nix
+++ b/pkgs/by-name/sw/swayws/package.nix
@@ -4,31 +4,31 @@
   rustPlatform,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "swayws";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitLab {
     owner = "w0lff";
-    repo = pname;
+    repo = "swayws";
     # Specifying commit hash rather than tag because upstream has
     # rewritten a tag before:
     # https://gitlab.com/w0lff/swayws/-/issues/1#note_1342349382
-    rev = "98f0d5c1896b10e890e1727654f1cf3b34a2371e";
-    hash = "sha256-zeM6/x2vjZ2IL+nZz1WBf5yY4C6ovmxyvgVLD54BKVc=";
+    rev = "0c125d65f9fe9269f78ddaf575cd39f00f749659";
+    hash = "sha256-ILS7r1gL6fXeX58CJ+gHvQ5Cst7PbK4yNw2Dh5l9IEc=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-/n41JGypLsFd02tW5WuxXsATn7/I09N+dOiq0H0QDug=";
+  cargoHash = "sha256-AS1vEnNLDLsNaIZ6pLrsQpQy9+bSoCn5oyj8SXjJ+OE=";
 
   # swayws does not have any tests
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Sway workspace tool which allows easy moving of workspaces to and from outputs";
     mainProgram = "swayws";
     homepage = "https://gitlab.com/w0lff/swayws";
-    license = licenses.mit;
-    maintainers = [ maintainers.atila ];
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.atila ];
   };
 }
