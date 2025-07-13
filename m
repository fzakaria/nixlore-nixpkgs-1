From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sbcl.pkgs.april: fix build after bump
Date: Sun, 13 Jul 2025 19:35:29 +0000
Message-ID: <424897.patch.9d00c816c092@nixpkgs.nixlore.dev>
In-Reply-To: <424897@nixpkgs.nixlore.dev>
References: <424897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424897/commits/9d00c816c092b3c32206d375c9ff5fbe7e7c3d7f
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the 'cape' system to the build, which is required by april, but was missing.
---
 pkgs/development/lisp-modules/packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index ea47ea457262..06730aed4604 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -101,6 +101,10 @@ let
         ];
       });
 
+      april = super.april.overrideLispAttrs (o: {
+        systems = o.systems ++ [ "cape" ];
+      });
+
       cl-notify = build-asdf-system {
         pname = "cl-notify";
         version = "20080904-138ca7038";
