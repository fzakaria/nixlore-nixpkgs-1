From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-nova: init at 1.2.0
Date: Sat, 01 Jun 2024 19:32:04 +0000
Message-ID: <316457.rc1623271576@nixpkgs.nixlore.dev>
In-Reply-To: <316457.rc1623260832@nixpkgs.nixlore.dev>
References: <316457@nixpkgs.nixlore.dev> <316457.rc1623260832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316457#discussion_r1623271576
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix

Can confirm I'm having issues with it configuring too @Nydragon. Ran `tmux run-shell` for my config and it displays the settings properly, here's my settings (I use Home-Manager to configure tmux)
```
programs.tmux = {
      enable = true;
 ..... many more settings not included
      plugins = with pkgs.tmuxPlugins; [
        sensible
        {
          plugin = yank;
          extraConfig = ''
            # Enable Mouse support for tmux-yank
            set -g @yank_with_mouse on
          '';
        }
        open
        fuzzback
        extrakto
        (mkIf (config.programs.fzf.enable) tmux-fzf)
        {
          plugin = nova;
          extraConfig = ''
            # -- statusline -----------------------------------------------------------------
            set -g @nova-nerdfonts true
            set -g @nova-nerdfonts-left 
            set -g @nova-nerdfonts-right 
            set -g @nova-rows 0
            # Colors
            set -gw window-status-current-style bold
            set -g "@nova-status-style-bg" "${c.base02}"
            set -g "@nova-status-style-fg" "${c.base05}"
            set -g "@nova-status-style-active-bg" "${c.base0D}"
            set -g "@nova-status-style-active-fg" "${c.base00}"
            #set -g "@nova-pane-active-border-style" "${c.base09}"
            #set -g "@nova-pane-border-style" "${c.base00}"
            # Declare Status
            #set -g @nova-segment-prefix "#{?client_prefix,Ω,ω}"
            # From https://github.com/o0th/tmux-nova/issues/33#issuecomment-1509927098
            set -g @nova-segment-action-prefix "#{?client_prefix,PREFIX,}#{?#{==:#{pane_mode},copy-mode}, COPY,}#{?#{==:#{pane_mode},view-mode}, VIEW,󰻀}"
            set -g @nova-segment-action-prefix-colors "${c.base0F} ${c.base00}"
            set -g @nova-pane "#I [#W]"
            #set -g @nova-segment-whoami "#(whoami)@#h"
            #set -g @nova-segment-whoami-colors "$light_purple $white"
            set -g @nova-pane "#I#{?pane_in_mode, #{pane_mode},} [#W]"
            # Declare system info
            set -g @nova-segment-battery "#{battery_icon_status} #{battery_percentage}"
            set -g @nova-segment-battery-colors "${c.base0E} ${c.base00}"
            #set -g @batt_icon_status_charging '↑'
            #set -g @batt_icon_status_discharging '↓'
            set -g @nova-segment-cpu "CPU #{cpu_percentage}"
            set -g @nova-segment-cpu-colors "${c.base09} ${c.base00}"
            set -g @nova-segment-ram "RAM #{ram_percentage}"
            set -g @nova-segment-ram-colors "${c.base0F} ${c.base00}"
            set -g @nova-segment-time "#(date +'%a %m/%d ${
              if cfg.clock24
              then "%H:%M"
              else "%I:%M %p"
            }') #(date +%Z)"
            set -g @nova-segment-time-colors "${c.base03} ${c.base05}"
            set -g @nova-segments-0-left "action-prefix"
            set -g @nova-segments-0-right "battery cpu ram time"
          '';
        }
      ];
    };
```
