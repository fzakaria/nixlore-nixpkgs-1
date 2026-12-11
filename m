From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pulseaudio-module-xrdp: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:08:40 +0000
Message-ID: <600995.patch.5c740d638118@nixpkgs.nixlore.dev>
In-Reply-To: <600995@nixpkgs.nixlore.dev>
References: <600995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600995/commits/5c740d638118ff1df9adbdab9d7f1e192e072ee6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix b/pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix
index 2d8f61780942..c63be31937a8 100644
--- a/pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix
+++ b/pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix
@@ -2,8 +2,10 @@
   stdenv,
   fetchFromGitHub,
   lib,
+  bashNonInteractive,
   pulseaudio,
   autoreconfHook,
+  libtool,
   pkg-config,
   nixosTests,
   gitUpdater,
@@ -41,9 +43,17 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+  ];
+
+  buildInputs = [
+    bashNonInteractive # Shebang of pulseaudio_xrdp_init
+    libtool # ltdl.h, included by pulsecore/module.h
     pulseaudio.dev
   ];
 
