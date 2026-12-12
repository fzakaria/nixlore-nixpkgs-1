From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pianobooster: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:17:26 +0000
Message-ID: <601306.patch.f53d654cb27d@nixpkgs.nixlore.dev>
In-Reply-To: <601306@nixpkgs.nixlore.dev>
References: <601306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601306/commits/f53d654cb27d3820f478bd7046753352b5514f68
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pianobooster/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pi/pianobooster/package.nix b/pkgs/by-name/pi/pianobooster/package.nix
index 4de5ff47b054..a67f1c8c43ab 100644
--- a/pkgs/by-name/pi/pianobooster/package.nix
+++ b/pkgs/by-name/pi/pianobooster/package.nix
@@ -43,6 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace src/CMakeLists.txt --replace-fail "ADD_DEFINITIONS(-std=c++11)" ""
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
