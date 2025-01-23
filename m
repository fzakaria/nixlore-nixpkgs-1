From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] frigate.web: add missing meta
Date: Thu, 23 Jan 2025 01:39:04 +0000
Message-ID: <375967.patch.75188e928f1b@nixpkgs.nixlore.dev>
In-Reply-To: <375967@nixpkgs.nixlore.dev>
References: <375967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375967/commits/75188e928f1b9a2102aed0a8482c94d8dcf3d815
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems reasonable to just use that from the parent package.
---
 pkgs/by-name/fr/frigate/web.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fr/frigate/web.nix b/pkgs/by-name/fr/frigate/web.nix
index ed6faf2d4c0f..fb194d89ffce 100644
--- a/pkgs/by-name/fr/frigate/web.nix
+++ b/pkgs/by-name/fr/frigate/web.nix
@@ -1,5 +1,6 @@
 {
   buildNpmPackage,
+  frigate,
   src,
   version,
 }:
@@ -33,4 +34,6 @@ buildNpmPackage {
   installPhase = ''
     cp -rv dist/ $out
   '';
+
+  inherit (frigate) meta;
 }
