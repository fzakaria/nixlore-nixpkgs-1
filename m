From: "Gabe Dunn" <gabe@sent.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zinit: add installation of doc files
Date: Wed, 03 Jan 2024 00:49:00 +0000
Message-ID: <278384.patch.4236969a5f4d@nixpkgs.nixlore.dev>
In-Reply-To: <278384@nixpkgs.nixlore.dev>
References: <278384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278384/commits/4236969a5f4d82aab502bbbbeebc3a39c11df876
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zinit/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/shells/zsh/zinit/default.nix b/pkgs/shells/zsh/zinit/default.nix
index 7b41d8505c21..ec3fe9adb04b 100644
--- a/pkgs/shells/zsh/zinit/default.nix
+++ b/pkgs/shells/zsh/zinit/default.nix
@@ -32,6 +32,9 @@ stdenvNoCC.mkDerivation rec {
     # find zmodules/ -type f -exec install -m 744 "{}" "$outdir/{}" \;
 
   '';
+  postInstall = ''
+    installManPage doc/zinit.1
+  '';
   #TODO:doc output
 
   meta = with lib; {
