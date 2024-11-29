From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libdict: fix darwin build
Date: Fri, 29 Nov 2024 15:22:48 +0000
Message-ID: <360141.patch.106cf3d281e7@nixpkgs.nixlore.dev>
In-Reply-To: <360141@nixpkgs.nixlore.dev>
References: <360141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360141/commits/106cf3d281e705446c5e3df44eaeab1ece40f131
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdict/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libdict/package.nix b/pkgs/by-name/li/libdict/package.nix
index 72567b2de818..c9eb090fd4e6 100644
--- a/pkgs/by-name/li/libdict/package.nix
+++ b/pkgs/by-name/li/libdict/package.nix
@@ -28,6 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
     "-DLIBDICT_SHARED=${if stdenv.hostPlatform.isStatic then "OFF" else "ON"}"
   ];
 
+  env.NIX_CFLAGS_COMPILE = toString (
+    lib.optionals stdenv.cc.isClang [
+      "-Wno-error=strict-prototypes"
+      "-Wno-error=newline-eof"
+    ]
+  );
+
   doCheck = true;
 
   meta = with lib; {
