From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] givaro: meta.homepage + modernize
Date: Sat, 29 Mar 2025 23:12:21 +0000
Message-ID: <394461.patch.96f28a6face0@nixpkgs.nixlore.dev>
In-Reply-To: <394461@nixpkgs.nixlore.dev>
References: <394461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394461/commits/96f28a6face0190b102e7666807696b9e94ca3ba
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/givaro/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/givaro/default.nix b/pkgs/development/libraries/givaro/default.nix
index 144378d239c0..4271952e11d1 100644
--- a/pkgs/development/libraries/givaro/default.nix
+++ b/pkgs/development/libraries/givaro/default.nix
@@ -12,12 +12,14 @@
 stdenv.mkDerivation rec {
   pname = "givaro";
   version = "4.2.0";
+
   src = fetchFromGitHub {
     owner = "linbox-team";
-    repo = pname;
-    rev = "v${version}";
+    repo = "givaro";
+    tag = "v${version}";
     sha256 = "sha256-KR0WJc0CSvaBnPRott4hQJhWNBb/Wi6MIhcTExtVobQ=";
   };
+
   patches = [
     # Pull upstream fix for gcc-13:
     #   https://github.com/linbox-team/givaro/pull/218
@@ -83,6 +85,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "C++ library for arithmetic and algebraic computations";
+    homepage = "https://casys.gricad-pages.univ-grenoble-alpes.fr/givaro/";
     mainProgram = "givaro-config";
     license = lib.licenses.cecill-b;
     maintainers = [ lib.maintainers.raskin ];
