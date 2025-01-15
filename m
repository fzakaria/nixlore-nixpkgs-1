From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alpaca: add nix-update-script
Date: Wed, 15 Jan 2025 22:12:19 +0000
Message-ID: <374152.patch.57718cbd821d@nixpkgs.nixlore.dev>
In-Reply-To: <374152@nixpkgs.nixlore.dev>
References: <374152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374152/commits/57718cbd821d3649158129978703c17ed9b7181f
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alpaca/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/al/alpaca/package.nix b/pkgs/by-name/al/alpaca/package.nix
index 4b914396aa59..242b6e772a65 100644
--- a/pkgs/by-name/al/alpaca/package.nix
+++ b/pkgs/by-name/al/alpaca/package.nix
@@ -15,6 +15,7 @@
   ollama,
   vte-gtk4,
   libspelling,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -74,6 +75,8 @@ python3Packages.buildPythonApplication rec {
     "--set FLATPAK_DEST ${placeholder "out"}"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Ollama client made with GTK4 and Adwaita";
     longDescription = ''
