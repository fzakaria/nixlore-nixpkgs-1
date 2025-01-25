From: "andre" <andre-eberhard@freenet.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ardour: bump c++ standard to c++17
Date: Sat, 25 Jan 2025 22:46:30 +0000
Message-ID: <376823.patch.e4fbae664e00@nixpkgs.nixlore.dev>
In-Reply-To: <376823@nixpkgs.nixlore.dev>
References: <376823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376823/commits/e4fbae664e0063f97b7974dab30c7f2869c4f924
X-GitHub-Login: aewatt95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a build issue with boost.

Additionally, C++11 will no longer be supported starting with Ardour 9.0.
---
 pkgs/applications/audio/ardour/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
index f923356b5604..b24da8fb3297 100644
--- a/pkgs/applications/audio/ardour/default.nix
+++ b/pkgs/applications/audio/ardour/default.nix
@@ -160,7 +160,7 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals videoSupport [ harvid xjadeo ];
 
   wafConfigureFlags = [
-    "--cxx11"
+    "--cxx17"
     "--docs"
     "--freedesktop"
     "--no-phone-home"
