From: "Bojun Ren" <bj.ren.coding@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cheat: fix zsh completion
Date: Fri, 11 Oct 2024 15:35:07 +0000
Message-ID: <347943.patch.228aecc36587@nixpkgs.nixlore.dev>
In-Reply-To: <347943@nixpkgs.nixlore.dev>
References: <347943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347943/commits/228aecc36587ea36bd12eee7d82efb8d2e1846db
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cheat/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/applications/misc/cheat/default.nix b/pkgs/applications/misc/cheat/default.nix
index ef8780f1e88b..07b4eaa39826 100644
--- a/pkgs/applications/misc/cheat/default.nix
+++ b/pkgs/applications/misc/cheat/default.nix
@@ -16,6 +16,21 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  patches = [
+    (builtins.toFile "fix-zsh-completion.patch" ''
+      diff --git a/scripts/cheat.zsh b/scripts/cheat.zsh
+      index befe1b2..675c9f8 100755
+      --- a/scripts/cheat.zsh
+      +++ b/scripts/cheat.zsh
+      @@ -62,4 +62,4 @@ _cheat() {
+         esac
+       }
+
+      -compdef _cheat cheat
+      +_cheat "$@"
+    '')
+  ];
+
   postInstall = ''
     installManPage doc/cheat.1
     installShellCompletion scripts/cheat.{bash,fish,zsh}
