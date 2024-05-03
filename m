From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dunst: 1.10.0 -> 1.11.0
Date: Fri, 03 May 2024 20:23:53 +0000
Message-ID: <305398.rc1589694107@nixpkgs.nixlore.dev>
In-Reply-To: <305398.patch.8168cd0342ec@nixpkgs.nixlore.dev>
References: <305398@nixpkgs.nixlore.dev> <305398.patch.8168cd0342ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305398#discussion_r1589694107
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dunst/package.nix b/pkgs/by-name/du/dunst/package.nix
> @@ -42,8 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
>      wrapProgram $out/bin/dunstctl \
>        --prefix PATH : "${lib.makeBinPath [ coreutils dbus ]}"
>  
> -    install -D contrib/_dunst.zshcomp $out/share/zsh/site-functions/_dunst
> -    install -D contrib/_dunstctl.zshcomp $out/share/zsh/site-functions/_dunstctl
>      substituteInPlace $out/share/zsh/site-functions/_dunstctl \

fish completions can use jq too but use awk as a fallback


```
$ ./result/bin/dunstctl history | awk '/"id" :/ {getline; getline; print $3}'
4
$ ./result/bin/dunstctl history | jq -r '.data[][] | "\(.id.data)\t\(.appname.data)"'
5	Element
4	notify-send
```
