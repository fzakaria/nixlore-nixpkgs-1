From: "gytars" <161082146+gytars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eid-mw: add `wrapGAppsHook`
Date: Fri, 23 Feb 2024 20:54:51 +0000
Message-ID: <290977.patch.eb351bd1714a@nixpkgs.nixlore.dev>
In-Reply-To: <290977@nixpkgs.nixlore.dev>
References: <290977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290977/commits/eb351bd1714ad3249a556d3114f54ba08fe2aaaa
X-GitHub-Login: gytars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the error:
`Settings schema 'org.gtk.Settings.FileChooser' is not installed`
when trying to save during using eid-viewer.
---
 pkgs/tools/security/eid-mw/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/eid-mw/default.nix b/pkgs/tools/security/eid-mw/default.nix
index 36f1245de43e..5a330c7126fa 100644
--- a/pkgs/tools/security/eid-mw/default.nix
+++ b/pkgs/tools/security/eid-mw/default.nix
@@ -16,6 +16,7 @@
 , openssl
 , p11-kit
 , pcsclite
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -36,7 +37,7 @@ stdenv.mkDerivation rec {
   '';
 
 
-  nativeBuildInputs = [ autoreconfHook autoconf-archive pkg-config makeWrapper ];
+  nativeBuildInputs = [ wrapGAppsHook autoreconfHook autoconf-archive pkg-config makeWrapper ];
   buildInputs = [ curl gtk3 libassuan libbsd libproxy libxml2 openssl p11-kit pcsclite ];
 
   preConfigure = ''
