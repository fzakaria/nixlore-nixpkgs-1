From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfakekey: fix cross build
Date: Tue, 21 Jan 2025 16:19:31 +0000
Message-ID: <375579.patch.f0915ee880d4@nixpkgs.nixlore.dev>
In-Reply-To: <375579@nixpkgs.nixlore.dev>
References: <375579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375579/commits/f0915ee880d4acf6541dc1d364825d21205659f2
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfakekey/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libfakekey/package.nix b/pkgs/by-name/li/libfakekey/package.nix
index 9a90ea45bd87..2d01260e8f66 100644
--- a/pkgs/by-name/li/libfakekey/package.nix
+++ b/pkgs/by-name/li/libfakekey/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-QNJlxZ9uNwNgFWm9qRJdPfusx7dXHZajjFH7wDhpgcs=";
   };
 
-  preConfigure = "./autogen.sh";
+  configureScript = "./autogen.sh";
 
   nativeBuildInputs = [
     automake
