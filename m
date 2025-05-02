From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libcmatrix: unbreak on darwin
Date: Fri, 02 May 2025 13:30:45 +0000
Message-ID: <403630.patch.49a22b2e6dd1@nixpkgs.nixlore.dev>
In-Reply-To: <403630@nixpkgs.nixlore.dev>
References: <403630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403630/commits/49a22b2e6dd1c795779ef9823a8777283b98c2fe
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcmatrix/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libcmatrix/package.nix b/pkgs/by-name/li/libcmatrix/package.nix
index 4994dfe8697d..2356e3936073 100644
--- a/pkgs/by-name/li/libcmatrix/package.nix
+++ b/pkgs/by-name/li/libcmatrix/package.nix
@@ -6,6 +6,7 @@
   libgcrypt,
   libsecret,
   libsoup_3,
+  cmake,
   meson,
   ninja,
   olm,
@@ -30,6 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
+
+    cmake # used by meson to find olm
   ];
 
   buildInputs = [
@@ -42,6 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
   ];
 
+  prePatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # 0u is not a valid version number on darwin
+    substituteInPlace src/meson.build --replace-fail "soversion: '0u'," "soversion: '0',"
+  '';
+
   meta = {
     changelog = "https://source.puri.sm/Librem5/libcmatrix/-/blob/${finalAttrs.src.tag}/NEWS";
     description = "Matrix protocol library written in C using GObject";
