From: "git" <fernsehmuell@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hostmux: add updater
Date: Sun, 27 Oct 2024 12:16:46 +0000
Message-ID: <351639.patch.b138ebfa1867@nixpkgs.nixlore.dev>
In-Reply-To: <351639@nixpkgs.nixlore.dev>
References: <351639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351639/commits/b138ebfa18674d4d068549b8a59eefa2ded2f1ff
X-GitHub-Login: fernsehmuell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hostmux/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/hostmux/default.nix b/pkgs/tools/misc/hostmux/default.nix
index 27e714a5e7f7..62be6e821306 100644
--- a/pkgs/tools/misc/hostmux/default.nix
+++ b/pkgs/tools/misc/hostmux/default.nix
@@ -4,6 +4,7 @@
 , installShellFiles
 , openssh
 , tmux
+, gitUpdater
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = gitUpdater { };
+
   meta = {
     description = "Small wrapper script for tmux to easily connect to a series of hosts via ssh and open a split pane for each of the hosts";
     homepage = "https://github.com/hukl/hostmux";
