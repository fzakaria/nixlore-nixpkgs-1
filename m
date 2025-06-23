From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: Steam's desktop session doesn't invoke systemd unit graphical-session.target
Date: Mon, 23 Jun 2025 05:52:26 +0000
Message-ID: <419121.c2995020945@nixpkgs.nixlore.dev>
In-Reply-To: <419121@nixpkgs.nixlore.dev>
References: <419121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419121#issuecomment-2995020945
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps a steam-session target could be created somewhere to mimic the behavior of the other DE options?

```diff
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -18,8 +18,14 @@
       );
     in
     pkgs.writeShellScriptBin "steam-gamescope" ''
+      # Import environment variables for systemd user
+      systemctl --user import-environment DISPLAY WAYLAND_DISPLAY
+      # Start a session target that binds to graphical-session.target
+      systemctl --user start steam-session.target
       ${builtins.concatStringsSep "\n" exports}
       gamescope --steam ${builtins.toString cfg.gamescopeSession.args} -- steam ${builtins.toString cfg.gamescopeSession.steamArgs}
+      # On exit, stop the session target
+      systemctl --user stop steam-session.target
     '';
 
   gamescopeSessionFile =
@@ -235,6 +241,14 @@
       gamescopeSessionFile
     ];
 
+    # Create systemd target for steam session 
+    systemd.user.targets.steam-session = lib.mkIf cfg.gamescopeSession.enable {
+      description = "Steam (gamescope) session";
+      bindsTo = [ "graphical-session.target" ];
+      wants = [ "graphical-session-pre.target" ];
+      after = [ "graphical-session-pre.target" ];
+    };
+
     # enable 32bit pulseaudio/pipewire support if needed
     services.pulseaudio.support32Bit = config.services.pulseaudio.enable;
     services.pipewire.alsa.support32Bit = config.services.pipewire.alsa.enable;
```

https://github.com/NixOS/nixpkgs/blob/b367269ff3a9a6747a1e63b05be1c297364ba5bc/nixos/modules/programs/wayland/sway.nix#L158-L180

https://github.com/NixOS/nixpkgs/blob/b367269ff3a9a6747a1e63b05be1c297364ba5bc/nixos/modules/programs/wayland/dwl.nix#L49-L71
