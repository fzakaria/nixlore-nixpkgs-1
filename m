From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] paperless-ngx: pin nodejs_20
Date: Wed, 04 Dec 2024 21:21:20 +0000
Message-ID: <361878.patch.bd485fc80609@nixpkgs.nixlore.dev>
In-Reply-To: <361878@nixpkgs.nixlore.dev>
References: <361878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361878/commits/bd485fc80609c3d1ce06dc5c6af4b0013449504d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build with 22
---
 pkgs/by-name/pa/paperless-ngx/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 4005d852a895..bb43fbf8cb24 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch2,
   buildNpmPackage,
+  nodejs_20,
   nixosTests,
   gettext,
   python3,
@@ -98,6 +99,8 @@ let
     pname = "paperless-ngx-frontend";
     inherit version src;
 
+    nodejs = nodejs_20;  # does not build with 22
+
     postPatch = ''
       cd src-ui
     '';
