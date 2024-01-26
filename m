From: "Manuel Frischknecht" <manuel.frischknecht@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colobot: 0.2.0-alpha -> 0.2.1-alpha
Date: Fri, 26 Jan 2024 14:36:56 +0000
Message-ID: <284034.patch.051a10c4e2c9@nixpkgs.nixlore.dev>
In-Reply-To: <284034@nixpkgs.nixlore.dev>
References: <284034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284034/commits/051a10c4e2c93703fe4b260df718203a561b213d
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`colobot` 0.2.0 stopped building with GCC 13, as GCC stopped
transitively including standard header files like `cstdint` in
various scenarios. Luckily, these issues were already solved
upstream, and simply upgrading colobot to v. 0.2.1-alpha fixes
the Nixpkgs build on current GCC versions.
---
 pkgs/games/colobot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/colobot/default.nix b/pkgs/games/colobot/default.nix
index e1070843811c..90018acd50d5 100644
--- a/pkgs/games/colobot/default.nix
+++ b/pkgs/games/colobot/default.nix
@@ -9,13 +9,13 @@ stdenv.mkDerivation rec {
   pname = "colobot";
   # Maybe require an update to package colobot-data as well
   # in file data.nix next to this one
-  version = "0.2.0-alpha";
+  version = "0.2.1-alpha";
 
   src = fetchFromGitHub {
     owner = "colobot";
     repo = pname;
     rev = "colobot-gold-${version}";
-    sha256 = "sha256-Nu7NyicNIk5yza9sXfd4KbGdB65guVuGREd6rwRU3lU=";
+    hash = "sha256-3iea2+5xCT0//NAjMHrynZKSoiOSgLTNMUQkRhXuXg8=";
   };
 
   nativeBuildInputs = [ cmake xmlstarlet doxygen python3 ];
