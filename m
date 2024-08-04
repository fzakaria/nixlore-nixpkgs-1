From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] antora: add naho as maintainer
Date: Sun, 04 Aug 2024 22:01:34 +0000
Message-ID: <332341.patch.4ce54003350c@nixpkgs.nixlore.dev>
In-Reply-To: <332341@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341/commits/4ce54003350ccc95f6ca2a0c3d4bede4a0db1f8b
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To simplify maintenance of the antora-ui-default and
antora-lunr-extension packages, naho should also be added as a
maintainer for the core Antora package.

Link: https://github.com/NixOS/nixpkgs/pull/332341
---
 pkgs/by-name/an/antora/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/antora/package.nix b/pkgs/by-name/an/antora/package.nix
index 74a9ca183be6..87653e0cf330 100644
--- a/pkgs/by-name/an/antora/package.nix
+++ b/pkgs/by-name/an/antora/package.nix
@@ -40,7 +40,12 @@ buildNpmPackage rec {
     homepage = "https://antora.org";
     license = licenses.mpl20;
     mainProgram = "antora";
-    maintainers = [ maintainers.ehllie ];
+
+    maintainers = with maintainers; [
+      ehllie
+      naho
+    ];
+
     platforms = lib.platforms.all;
   };
 }
