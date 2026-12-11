From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] phodav: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:20:53 +0000
Message-ID: <601005.patch.f1d9e141f91a@nixpkgs.nixlore.dev>
In-Reply-To: <601005@nixpkgs.nixlore.dev>
References: <601005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601005/commits/f1d9e141f91ad385ff963e3c60c813d7b5a2ed65
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phodav/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ph/phodav/package.nix b/pkgs/by-name/ph/phodav/package.nix
index c965f5856213..ee041fb5c2be 100644
--- a/pkgs/by-name/ph/phodav/package.nix
+++ b/pkgs/by-name/ph/phodav/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  gettext,
   pkg-config,
   libsoup_3,
   libxml2,
@@ -26,7 +27,11 @@ stdenv.mkDerivation rec {
     sha256 = "OS7C0G1QMA3P8e8mmiqYUwTim841IAAvyiny7cHRONE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
+    gettext
     pkg-config
     meson
     ninja
