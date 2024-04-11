From: "Ziqi-Yang" <Ziqi-Yang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wechat-uos: IM is broken on specific DE
Date: Thu, 11 Apr 2024 12:03:46 +0000
Message-ID: <303295.c2049545733@nixpkgs.nixlore.dev>
In-Reply-To: <303295@nixpkgs.nixlore.dev>
References: <303295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303295#issuecomment-2049545733
X-GitHub-Login: Ziqi-Yang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope.
Steps I ran:
1. remove the previously installed wechat-uos
2. copy the new build file in your commit into `default.nix`
3. run command `nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'`
4. run command `cp ./result/share/applications/com.tencent.wechat.desktop ~/.local/share/applications/`
5. use Hyprland shortcut key to launch `rofi-wayland` -> wechat-uos -> not work
6. run command `./result/bin/wechat-uos ` -> can work
