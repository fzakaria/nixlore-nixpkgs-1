From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xzoom: fix gcc-14
Date: Tue, 31 Dec 2024 22:21:29 +0000
Message-ID: <369803.patch.75679255a870@nixpkgs.nixlore.dev>
In-Reply-To: <369803@nixpkgs.nixlore.dev>
References: <369803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369803/commits/75679255a870dbec863c0cd76a521b4fe5b0f565
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

include `unistd.h` to fix implicit function declaration errors
---
 pkgs/by-name/xz/xzoom/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xz/xzoom/package.nix b/pkgs/by-name/xz/xzoom/package.nix
index 6f456b8d8129..5cd13fc5a712 100644
--- a/pkgs/by-name/xz/xzoom/package.nix
+++ b/pkgs/by-name/xz/xzoom/package.nix
@@ -26,6 +26,10 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  postPatch = ''
+    sed -i 1i'#include <unistd.h>' xzoom.c
+  '';
+
   nativeBuildInputs = [
     imake
     gccmakedep
