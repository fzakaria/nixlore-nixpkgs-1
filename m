From: "eymeric" <eymericdechelette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hyperhdr: Fix dlopen path for alsa-lib
Date: Wed, 16 Apr 2025 06:10:38 +0000
Message-ID: <399079.patch.6b6a730201a7@nixpkgs.nixlore.dev>
In-Reply-To: <399079@nixpkgs.nixlore.dev>
References: <399079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399079/commits/6b6a730201a7b5bc072b9dfb132a38c0296fc6fd
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyperhdr/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/hy/hyperhdr/package.nix b/pkgs/by-name/hy/hyperhdr/package.nix
index 0a9463febbf0..05c4437839f3 100644
--- a/pkgs/by-name/hy/hyperhdr/package.nix
+++ b/pkgs/by-name/hy/hyperhdr/package.nix
@@ -50,6 +50,11 @@ stdenv.mkDerivation rec {
     ./unvendor.patch
   ];
 
+  postPatch = ''
+    substituteInPlace sources/sound-capture/linux/SoundCaptureLinux.cpp \
+      --replace-fail "libasound.so.2" "${lib.getLib alsa-lib}/lib/libasound.so.2"
+  '';
+
   cmakeFlags = [
     "-DPLATFORM=linux"
     (cmakeBool "USE_SYSTEM_FLATBUFFERS_LIBS" true)
