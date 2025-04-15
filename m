From: "magic_rb" <richard@brezak.sk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] `nixos/uwsm`: add `X-LightDM-Session-Type=wayland` to the session desktop files
Date: Tue, 15 Apr 2025 09:18:02 +0000
Message-ID: <398809.patch.117551bf21d9@nixpkgs.nixlore.dev>
In-Reply-To: <398809@nixpkgs.nixlore.dev>
References: <398809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398809/commits/117551bf21d9274acf67be745436844376253940
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without `X-LightDM-Session-Type=wayland` LightDM doesn't know it's looking at a
wayland session file and will try to do `<xserver> <session-wrapper> <uwsm>`,
which will obviously fail.
---
 nixos/modules/programs/wayland/uwsm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
index 0debb2d6e9ce..3503dc6769fa 100644
--- a/nixos/modules/programs/wayland/uwsm.nix
+++ b/nixos/modules/programs/wayland/uwsm.nix
@@ -18,6 +18,7 @@ let
         Comment=${opts.comment}
         Exec=${lib.getExe cfg.package} start -F -- ${opts.binPath} ${lib.strings.escapeShellArgs opts.extraArgs}
         Type=Application
+        X-LightDM-Session-Type=wayland
       '';
       destination = "/share/wayland-sessions/${opts.name}-uwsm.desktop";
       derivationArgs = {
