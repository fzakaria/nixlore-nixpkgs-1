From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble running Squeekboard under SwayWM
Date: Mon, 04 Nov 2024 18:03:34 +0000
Message-ID: <353415.c2455372999@nixpkgs.nixlore.dev>
In-Reply-To: <353415@nixpkgs.nixlore.dev>
References: <353415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353415#issuecomment-2455372999
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aah I see, thank you! Is there perchance also a toggle command? This would be easier to tie to a button for use on touch screens

https://github.com/search?q=%2Fbusctl.%2Bosk0%2F&type=code

When I played around with my pinephone in 2021 I was using lisgd

```
exec lisgd -v -t 200 -d "/dev/input/by-path/platform-1c2ac00.i2c-event" \
 -g "1,LR,*,*, false" \
 -g "1,RL,*,*, false" \
 -g "1,UD,*,*, false" \
 -g "1,DU,*,*, false" \
 -g "2,LR,*,*, swaymsg workspace prev" \
 -g "2,RL,*,*, swaymsg workspace next" \
 -g "2,UD,*,*, swaymsg exec keyboard-show false" \
 -g "2,DU,*,*, swaymsg exec keyboard-show true" \
 -g "2,LU,*,*, swaymsg fullscreen" \
 -g "2,RD,*,*, swaymsg kill" \
 -g "3,LR,*,*, swaymsg focus right" \
 -g "3,RL,*,*, swaymsg focus left" \
 -g "3,UD,*,*, swaymsg focus down" \
 -g "3,DU,*,*, swaymsg focus up" \
 -g "4,LR,*,*, swaymsg move right" \
 -g "4,RL,*,*, swaymsg move left" \
 -g "4,UD,*,*, swaymsg move down" \
 -g "4,DU,*,*, swaymsg move up"
```

To show the keyboard on two finger up and down swipes

```
keyboard-show = pkgs.writeScriptBin "keyboard-show" ''
  #!/usr/bin/env bash
                                                                               
  set -e
                                                                               
  # Override default theme but allow selecting the replacement
  export GTK_THEME="Adwaita:dark"
  DIRS="$HOME/.config $(set -f; IFS=:; printf '%s\n' $XDG_CONFIG_DIRS)"
  for DIR in $DIRS; do
    if cat $DIR/squeekboard/gtk_theme 2> /dev/null; then
      export GTK_THEME="$(cat $DIR/squeekboard/gtk_theme 2> /dev/null)"
      break;
    fi;
  done;
                                                                               
  pidof squeekboard || ${pkgs.squeekboard}/bin/squeekboard &
  busctl call --user sm.puri.OSK0 /sm/puri/OSK0 sm.puri.OSK0 SetVisible b "$@"
'';
```
