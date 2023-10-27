From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/48] kbd: move to env
Date: Fri, 27 Oct 2023 11:34:18 +0000
Message-ID: <263773.patch.4292e6e72420@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773/commits/4292e6e724200990ecd8f1558edf20a6964d293b
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kbd/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kbd/default.nix b/pkgs/os-specific/linux/kbd/default.nix
index 9d97f73780d5..550ef7b001fa 100644
--- a/pkgs/os-specific/linux/kbd/default.nix
+++ b/pkgs/os-specific/linux/kbd/default.nix
@@ -74,12 +74,10 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [ check pam ];
-  NIX_LDFLAGS = lib.optional stdenv.hostPlatform.isStatic "-laudit";
   nativeBuildInputs = [ autoreconfHook pkg-config flex ];
 
-  passthru.tests = {
-    inherit (nixosTests) keymap kbd-setfont-decompress kbd-update-search-paths-patch;
-  };
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isStatic "-laudit";
+
   passthru = {
     gzip = gzip;
     updateScript = gitUpdater {
@@ -87,6 +85,9 @@ stdenv.mkDerivation rec {
        url = "https://github.com/legionus/kbd.git";
        rev-prefix = "v";
     };
+    tests = {
+      inherit (nixosTests) keymap kbd-setfont-decompress kbd-update-search-paths-patch;
+    };
   };
 
   meta = with lib; {
