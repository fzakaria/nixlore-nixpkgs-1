From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "bazecor: init at 1.3.2"
Date: Tue, 21 Nov 2023 14:02:49 +0000
Message-ID: <268964.patch.7070f402ba1d@nixpkgs.nixlore.dev>
In-Reply-To: <268964@nixpkgs.nixlore.dev>
References: <268964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268964/commits/7070f402ba1d40c7a57f93fb7d32caba49b18c8d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazecor/package.nix | 22 ----------------------
 1 file changed, 22 deletions(-)
 delete mode 100644 pkgs/by-name/ba/bazecor/package.nix

diff --git a/pkgs/by-name/ba/bazecor/package.nix b/pkgs/by-name/ba/bazecor/package.nix
deleted file mode 100644
index efc62cf353d8..000000000000
--- a/pkgs/by-name/ba/bazecor/package.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ lib
-, appimageTools
-, fetchurl
-}:
-
-appimageTools.wrapType2 rec {
-  pname = "bazecor";
-  version = "1.3.2";
-
-  src = fetchurl {
-    url = "https://github.com/Dygmalab/Bazecor/releases/download/bazecor-${version}/Bazecor-${version}-x64.AppImage";
-    hash = "sha256-afalUj3EqHX6ctCZgwGRf4kqv9AeVS+PAaBA4iK9jKk=";
-  };
-
-  meta = with lib; {
-    description = "Graphical configurator for Dygma Products";
-    homepage = "https://github.com/Dygmalab/Bazecor";
-    changelog = "https://github.com/Dygmalab/Bazecor/releases/tag/bazecor-${version}";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ kashw2 ];
-  };
-}
