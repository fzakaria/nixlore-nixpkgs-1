From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmuxPlugins.continuum
Date: Fri, 20 Jun 2025 06:36:03 +0000
Message-ID: <352290.c2989953058@nixpkgs.nixlore.dev>
In-Reply-To: <352290@nixpkgs.nixlore.dev>
References: <352290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352290#issuecomment-2989953058
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The continuum [README](https://github.com/tmux-plugins/tmux-continuum) says:

> This action starts automatically when the plugin is installed. Note it requires the status line to be on to run (since it uses a hook in status-right to run).

> In order to be executed periodically, the plugin updates the status-right tmux variable. In case some plugin (usually themes) overwrites the status-right variable, the autosave feature stops working. To fix this issue, place the plugin last in the TPM plugins list.

I've been experimenting  issues with tmux resurrect + continuum on and off. Right now (using nixos 25.05), the following works for me (not saying this is the only way it works, this file has been grown over time):

```nix
# tmux.nix
{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}:
let
  continuum = pkgs.tmuxPlugins.continuum.overrideAttrs (oldAttrs: {
    version = "unstable-2024-01-20";
    src = pkgs.fetchFromGitHub {
      owner = "tmux-plugins";
      repo = "tmux-continuum";
      rev = "0698e8f4b17d6454c71bf5212895ec055c578da0";
      sha256 = "sha256-W71QyLwC/MXz3bcLR2aJeWcoXFI/A3itjpcWKAdVFJY=";
    };
  });
  resurrect = pkgs.tmuxPlugins.resurrect;
  resurrect-tmux-sessions = pkgs.writeShellApplication {
    name = "resurrect-tmux-sessions";
    text = ''
      # Assumes `tmux` in PATH.
      # Note: Do *not* run `..../restore.sh` directly (i.e. without `tmux
      # run-shell`) because it would screw up window layouts (maybe due to
      # catppuccin?). `tmux run-shell` only works when tmux is running (i.e. an
      # initial session needs to be started).
      tmux run-shell ${resurrect}/share/tmux-plugins/resurrect/scripts/restore.sh
    '';
  };
in
{
  environment.systemPackages = with pkgs; [
    resurrect-tmux-sessions
  ];

  programs.fish.shellInit = ''
    function restore-tmux-sessions
      if tmux info &> /dev/null
        set --local sessions (tmux list-sessions | cut -d: -f 1 | paste -s)
        set --local session (tmux display-message -p "#S")
        if string match --quiet "0" $session; and string match "0" $sessions
          echo "Ctrl+C or restoring Tmux..." && sleep 5 && ${resurrect-tmux-sessions}/bin/resurrect-tmux-sessions
        else
          echo "Too many sessions." >&2
        end
      else
        echo "Tmux not running." >&2
      end
    end

    restore-tmux-sessions 2>/dev/null
  '';

  programs.tmux = {
    enable = true;
    plugins = [
      pkgs.tmuxPlugins.catppuccin
      resurrect
      continuum
    ];
    extraConfigBeforePlugins = ''
      set -g @continuum-save-interval '5'
      set -g status-right 'Continuum: #{continuum_status}'

      set -g @catppuccin_flavor 'frappe'
      set -g @catppuccin_window_current_text " #{window_name}"
      set -g @catppuccin_window_text " #{window_name}"
    '';
    extraConfig = ''
      set -g status-left-length 100 # otherwise, the session name gets abbreviated
      set -g status-left "#{E:@catppuccin_status_session}"
    '';
  };
}

```

(Upon a manual launch of `tmux` (or using `konsole -e tmux` as KDE autostart), all sessions get restored unless the user aborts within 5 seconds _or_ sessions already exist. I'm using `fish` as my shell but that doesn't matter IMHO.)
