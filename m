From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: fix make unit failed when unit too large
Date: Fri, 27 Oct 2023 17:15:48 +0000
Message-ID: <263555.rc1374850680@nixpkgs.nixlore.dev>
In-Reply-To: <263555.rc1373687112@nixpkgs.nixlore.dev>
References: <263555@nixpkgs.nixlore.dev> <263555.rc1373687112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263555#discussion_r1374850680
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -21,11 +21,12 @@ in rec {
> [...]
>            inherit (unit) text;
> +          passAsFile = [ "text" ];
>          }
>          ''
>            name=${shellEscape name}
>            mkdir -p "$out/$(dirname -- "$name")"
> -          echo -n "$text" > "$out/$name"
> +          mv "$textPath" "$out/$name"

I don't have a strong opinion on this.
I just noticed `writeTextFile` does it and went with it.

This is your territory, and I am not part of the systemd team.
I just wasn't sure if you've seen my review suggestion when you wrote yours, that's all :)
