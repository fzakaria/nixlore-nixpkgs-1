From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] jellyfin-web: pin nodejs_20
Date: Wed, 04 Dec 2024 21:21:21 +0000
Message-ID: <361878.patch.d39d69e211ea@nixpkgs.nixlore.dev>
In-Reply-To: <361878@nixpkgs.nixlore.dev>
References: <361878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361878/commits/d39d69e211eaffa85bec705c5da31bc42034c8cd
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build with 22
---
 pkgs/by-name/je/jellyfin-web/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/je/jellyfin-web/package.nix b/pkgs/by-name/je/jellyfin-web/package.nix
index 92551ba9df55..a8fc62c33780 100644
--- a/pkgs/by-name/je/jellyfin-web/package.nix
+++ b/pkgs/by-name/je/jellyfin-web/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   buildNpmPackage,
+  nodejs_20,
   nix-update-script,
   pkg-config,
   xcbuild,
@@ -25,6 +26,8 @@ buildNpmPackage rec {
       hash = "sha256-xmy2cr6MJSen6Pok3Wde4mBcu5pM4qtGEBfqMpGdAxY=";
     };
 
+  nodejs = nodejs_20;  # does not build with 22
+
   postPatch = ''
     substituteInPlace webpack.common.js \
       --replace-fail "git describe --always --dirty" "echo ${src.rev}" \
