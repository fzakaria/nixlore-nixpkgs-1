From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] quick-lookup: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:11:49 +0000
Message-ID: <600996.patch.568416f6e081@nixpkgs.nixlore.dev>
In-Reply-To: <600996@nixpkgs.nixlore.dev>
References: <600996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600996/commits/568416f6e081f0dc8aa5da0b953352897feacb66
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quick-lookup/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/qu/quick-lookup/package.nix b/pkgs/by-name/qu/quick-lookup/package.nix
index 0a463db059b0..2f559240d99d 100644
--- a/pkgs/by-name/qu/quick-lookup/package.nix
+++ b/pkgs/by-name/qu/quick-lookup/package.nix
@@ -30,6 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'gtk-update-icon-cache' 'gtk4-update-icon-cache'
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja
