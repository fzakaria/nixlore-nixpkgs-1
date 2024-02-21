From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] kicad.libraries.packages3d: use fetchZip's repack
Date: Wed, 21 Feb 2024 02:12:43 +0000
Message-ID: <290338.patch.50083b343cf0@nixpkgs.nixlore.dev>
In-Reply-To: <290338@nixpkgs.nixlore.dev>
References: <290338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290338/commits/50083b343cf09d3e38d515976189c4ab4a5059c4
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/kicad/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index fa0c7ae7a75e..f22199cbb3a7 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -99,6 +99,8 @@ let
     repo = "kicad-${name}";
     rev = versionsImport.${baseName}.libVersion.libSources.${name}.rev;
     sha256 = versionsImport.${baseName}.libVersion.libSources.${name}.sha256;
+    name = if (name == "packages3d") then "source.tar.gz" else "source";
+    repack = (name == "packages3d");
   };
 
   # only override `src` or `version` if building `kicad-unstable` with
