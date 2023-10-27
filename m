From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/48] add-opengl-runpath: substituteAll needs env
Date: Fri, 27 Oct 2023 11:33:59 +0000
Message-ID: <263773.patch.3d113ab3de17@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773/commits/3d113ab3de17884358794a50b05c7be311b83e49
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/add-opengl-runpath/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/add-opengl-runpath/default.nix b/pkgs/build-support/add-opengl-runpath/default.nix
index 5cab0937e074..877bac3e0faa 100644
--- a/pkgs/build-support/add-opengl-runpath/default.nix
+++ b/pkgs/build-support/add-opengl-runpath/default.nix
@@ -3,7 +3,7 @@
 stdenv.mkDerivation {
   name = "add-opengl-runpath";
 
-  driverLink = "/run/opengl-driver" + lib.optionalString stdenv.isi686 "-32";
+  env.driverLink = "/run/opengl-driver" + lib.optionalString stdenv.isi686 "-32";
 
   buildCommand = ''
     mkdir -p $out/nix-support
