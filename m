From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixtools: hexdump util-linux -> util-linuxMinimal
Date: Wed, 05 Mar 2025 19:50:10 +0000
Message-ID: <387372.patch.11008209788e@nixpkgs.nixlore.dev>
In-Reply-To: <387372@nixpkgs.nixlore.dev>
References: <387372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387372/commits/11008209788e4f139566b3153cee1781751f7126
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux depends on util-linux, and util-linux depends on systemd, which means when systemd is changed linux is rebuilt unnecessarily, this fixes this.
---
 pkgs/top-level/unixtools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
index b5c34fe6ba07..7e2e97200d93 100644
--- a/pkgs/top-level/unixtools.nix
+++ b/pkgs/top-level/unixtools.nix
@@ -107,7 +107,7 @@ let
       darwin = pkgs.darwin.diskdev_cmds;
     };
     hexdump = {
-      linux = pkgs.util-linux;
+      linux = pkgs.util-linuxMinimal;
       darwin = pkgs.darwin.shell_cmds;
     };
     hostname = {
