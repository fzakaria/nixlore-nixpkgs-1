From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wechat-uos: IM is broken on specific DE
Date: Thu, 11 Apr 2024 23:21:55 +0000
Message-ID: <303295.c2050707012@nixpkgs.nixlore.dev>
In-Reply-To: <303295@nixpkgs.nixlore.dev>
References: <303295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303295#issuecomment-2050707012
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nope. Steps I ran:
>
>     1. remove the previously installed wechat-uos
>
>     2. copy the new build file in your commit into `default.nix`
>
>     3. run command `nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'`
>
>     4. run command `cp ./result/share/applications/com.tencent.wechat.desktop ~/.local/share/applications/`
>
>     5. use Hyprland shortcut key to launch `rofi-wayland` -> wechat-uos -> not work
>
>     6. run command `./result/bin/wechat-uos ` -> can work

If `wechat-uos` can be running properly by `./result/bin/wechat-uos`, then I guess it may probably be related to https://github.com/davatorium/rofi/issues/955, which means `rofi` does not properly provide environment variables to my wrapper.

I will try to investigate whether there is anything I could do. In the meantime, you may try to use the workaround provided in that issue (Not recommended by devs, through) and see whether it works for you.
