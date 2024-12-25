From: "Anomalocaridid" <29845794+Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pysolfc: fix desktop entry
Date: Wed, 25 Dec 2024 01:59:37 +0000
Message-ID: <368047.patch.971457ce05d2@nixpkgs.nixlore.dev>
In-Reply-To: <368047@nixpkgs.nixlore.dev>
References: <368047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368047/commits/971457ce05d22325aa048b09f9a5e3bf929a4651
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pysolfc/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/games/pysolfc/default.nix b/pkgs/games/pysolfc/default.nix
index dede95fe0c80..5e01a2eae9b9 100644
--- a/pkgs/games/pysolfc/default.nix
+++ b/pkgs/games/pysolfc/default.nix
@@ -69,10 +69,6 @@ python311Packages.buildPythonApplication rec {
   patches = [ ./pysolfc-datadir.patch ];
 
   nativeBuildInputs = [ desktop-file-utils ];
-  postPatch = ''
-    desktop-file-edit --set-key Icon --set-value ${placeholder "out"}/share/icons/pysol01.png data/pysol.desktop
-    desktop-file-edit --set-key Comment --set-value "${meta.description}" data/pysol.desktop
-  '';
 
   postInstall = ''
     mkdir $out/share/PySolFC/cardsets
