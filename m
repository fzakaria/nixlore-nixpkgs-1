From: "Ziqi-Yang" <Ziqi-Yang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wechat-uos: IM is broken on specific DE
Date: Fri, 12 Apr 2024 07:03:37 +0000
Message-ID: <303295.c2051129632@nixpkgs.nixlore.dev>
In-Reply-To: <303295@nixpkgs.nixlore.dev>
References: <303295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303295#issuecomment-2051129632
X-GitHub-Login: Ziqi-Yang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! However, I cannot make it work when I use a Hyprland shortcut key to execute the command `rofi -run-command 'bash -c -i {cmd}' -show run` , nor the command `hyprctl dispatch exec "rofi -run-command 'bash -c -i {cmd}' -show run"` works inside a terminal environment. 

I find it is related to Home Manager's environment variable settings. According to https://github.com/hyprwm/Hyprland/issues/4477#issuecomment-1899224201, home manager's `sessionVariables` is only for interactive shells, which is not clear on the Home Manager's manual / differs from the behavior of `environment.sessionVariables` (will be merged into environment variables). After I set the environment variable `QT_IM_MODULE` to `fcitx` in Hyprland's configuration, the holy pitfall was solved.

This is my solution: 
https://git.sr.ht/~meow_king/nixos-config/tree/7dad0fb7743bc51081113f2d7653db5a5d9c9632/item/home/linux/desktop/hyprland.nix#L37-44,62-79,211-214
