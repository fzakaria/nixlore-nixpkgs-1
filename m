From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/30] grap: fix strict deps
Date: Thu, 04 Jul 2024 12:09:36 +0000
Message-ID: <324545.patch.fe9118678b1c@nixpkgs.nixlore.dev>
In-Reply-To: <324545@nixpkgs.nixlore.dev>
References: <324545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324545/commits/fe9118678b1c89d5dc29b5a02250135592e1916e
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

move swig4 from buildInputs to nativeBuildInputs
---
 pkgs/tools/security/grap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/grap/default.nix b/pkgs/tools/security/grap/default.nix
index 1d77e9bf99cb..4d8f347e048a 100644
--- a/pkgs/tools/security/grap/default.nix
+++ b/pkgs/tools/security/grap/default.nix
@@ -16,12 +16,12 @@ stdenv.mkDerivation rec {
     cmake
     flex
     python3
+    swig4
   ];
 
   buildInputs = [
     boost.all
     libseccomp
-    swig4
   ];
 
   strictDeps = true;
