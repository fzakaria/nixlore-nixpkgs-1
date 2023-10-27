From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: fix make unit failed when unit too large
Date: Fri, 27 Oct 2023 18:34:46 +0000
Message-ID: <263555.rc1374925916@nixpkgs.nixlore.dev>
In-Reply-To: <263555.rc1373687112@nixpkgs.nixlore.dev>
References: <263555@nixpkgs.nixlore.dev> <263555.rc1373687112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263555#discussion_r1374925916
X-GitHub-Login: ElvishJerricco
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

I just wanted to make sure it's been considered. If it's been fine for `writeTextFile` all this time, then it'll be fine here too. If you're happy with it, I'm cool with it too.
