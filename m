From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tzupdate: Fix ShellCheck issue
Date: Sat, 04 Jan 2025 17:10:06 +0000
Message-ID: <370908.patch.250a448259af@nixpkgs.nixlore.dev>
In-Reply-To: <370908@nixpkgs.nixlore.dev>
References: <370908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370908/commits/250a448259aff5a5ba138132957c25d9c1a301ad
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the following warning when setting
`systemd.enableStrictShellChecks = true`:

> In /nix/store/lbzbwz5w0r7rn1m2h3cwa57nfs0xy6dd-unit-script-tzupdate-start/bin/tzupdate-start line 6:
> timedatectl set-timezone $(/nix/store/q9bahab38yvn2lr3r3sdkvlnkg1rkzng-tzupdate-3.1.0/bin/tzupdate --print-only)
>                          ^-- SC2046 (warning): Quote this to prevent word splitting.
---
 nixos/modules/services/misc/tzupdate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/tzupdate.nix b/nixos/modules/services/misc/tzupdate.nix
index 17868e1c1171..188ef95e185d 100644
--- a/nixos/modules/services/misc/tzupdate.nix
+++ b/nixos/modules/services/misc/tzupdate.nix
@@ -28,7 +28,7 @@ in {
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
       script = ''
-        timedatectl set-timezone $(${lib.getExe pkgs.tzupdate} --print-only)
+        timedatectl set-timezone "$(${lib.getExe pkgs.tzupdate} --print-only)"
       '';
 
       serviceConfig = {
