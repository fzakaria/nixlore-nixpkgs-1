From: "Sergey Vlasov" <sigprof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ssh: pass XAUTHORITY to ssh-askpass
Date: Mon, 11 Dec 2023 13:17:53 +0000
Message-ID: <273537.patch.921ee60d2cce@nixpkgs.nixlore.dev>
In-Reply-To: <273537@nixpkgs.nixlore.dev>
References: <273537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273537/commits/921ee60d2cce0e8497f59b3ca212c6530b78bb1f
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ssh.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index 18eb3f938f3d..660ba620d96a 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -14,6 +14,7 @@ let
     ''
       #! ${pkgs.runtimeShell} -e
       export DISPLAY="$(systemctl --user show-environment | ${pkgs.gnused}/bin/sed 's/^DISPLAY=\(.*\)/\1/; t; d')"
+      export XAUTHORITY="$(systemctl --user show-environment | ${pkgs.gnused}/bin/sed 's/^XAUTHORITY=\(.*\)/\1/; t; d')"
       export WAYLAND_DISPLAY="$(systemctl --user show-environment | ${pkgs.gnused}/bin/sed 's/^WAYLAND_DISPLAY=\(.*\)/\1/; t; d')"
       exec ${askPassword} "$@"
     '';
