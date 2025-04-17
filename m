From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vengi-tools: add /bin/vengi-voxconvert on darwin
Date: Thu, 17 Apr 2025 22:33:23 +0000
Message-ID: <399609.patch.236a54dd8480@nixpkgs.nixlore.dev>
In-Reply-To: <399609@nixpkgs.nixlore.dev>
References: <399609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399609/commits/236a54dd848012bbff6d364799fa216fb5c8c07c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a CLI tool and so should be available outside of an .app bundle.
This also fixes passthru.tests on darwin.

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/applications/graphics/vengi-tools/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/graphics/vengi-tools/default.nix b/pkgs/applications/graphics/vengi-tools/default.nix
index a9f318fb8740..9b6c078fa53d 100644
--- a/pkgs/applications/graphics/vengi-tools/default.nix
+++ b/pkgs/applications/graphics/vengi-tools/default.nix
@@ -93,6 +93,9 @@ stdenv.mkDerivation (finalAttrs: {
       ''
         mkdir -p $out/Applications
         mv $out/*.app $out/Applications/
+
+        mkdir -p $out/bin
+        ln -s $out/Applications/vengi-voxconvert.app/Contents/MacOS/vengi-voxconvert $out/bin/vengi-voxconvert
       ''
     else
       # Set the data directory for each executable. We cannot set it at build time
