From: "Celio Grand" <celiogrand@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatbox: fix updateScript
Date: Tue, 08 Apr 2025 08:40:38 +0000
Message-ID: <397039.patch.38bb0e954624@nixpkgs.nixlore.dev>
In-Reply-To: <397039@nixpkgs.nixlore.dev>
References: <397039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397039/commits/38bb0e954624db321de4f06092c49df522c5376a
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatbox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chatbox/package.nix b/pkgs/by-name/ch/chatbox/package.nix
index 158fdb567f8a..ed6b6025a0c5 100644
--- a/pkgs/by-name/ch/chatbox/package.nix
+++ b/pkgs/by-name/ch/chatbox/package.nix
@@ -27,7 +27,7 @@ appimageTools.wrapType2 {
 
   passthru.updateScript = ''
     #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p curl grep common-updater-scripts
+    #!nix-shell -i bash -p curl gnugrep common-updater-scripts
     version=$(curl -I -X GET https://chatboxai.app/install_chatbox/linux | grep -oP 'Chatbox-\K[0-9]+\.[0-9]+\.[0-9]+')
     update-source-version chatbox $version
   '';
