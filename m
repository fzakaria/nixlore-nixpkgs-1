From: "loco-choco" <contact@locochoco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] irpf: add update script
Date: Mon, 01 Apr 2024 23:37:48 +0000
Message-ID: <300812.patch.0ce09b94c307@nixpkgs.nixlore.dev>
In-Reply-To: <300812@nixpkgs.nixlore.dev>
References: <300812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300812/commits/0ce09b94c307c5fa7e54a51c0ddc770c1d5ad079
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/finance/irpf/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
index 9bf9c1f2d0cc..4b358c62a13e 100644
--- a/pkgs/applications/finance/irpf/default.nix
+++ b/pkgs/applications/finance/irpf/default.nix
@@ -7,6 +7,7 @@
 , makeWrapper
 , unzip
 , xdg-utils
+, writeScript
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -22,6 +23,16 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-7Eh5XhZKs2DAQC33ICUG+mgjEU7H3jdYZSeiHNJ6I6Q=";
   };
 
+  passthru.updateScript = writeScript "update-irpf" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl pup common-updater-scripts
+
+    set -eu -o pipefail
+    #parses the html with the install links for the containers that contain the instalation files of type 'file archive, gets the version number of each version, and sorts to get the latest one on the website
+    version="$(curl -s https://www.gov.br/receitafederal/pt-br/centrais-de-conteudo/download/pgd/dirpf | pup '.rfb_container .rfb_ositem:parent-of(.fa-file-archive) attr{href}' | grep -oP "IRPF\K(\d+)-[\d.]+\d" | sort -r |  head -1)"
+    update-source-version irpf "$version"
+  '';
+
   nativeBuildInputs = [ unzip makeWrapper copyDesktopItems ];
 
   desktopItems = [
