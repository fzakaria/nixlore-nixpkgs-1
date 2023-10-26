From: "5aaee9" <5aaee9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: fix make unit failed when unit too large
Date: Thu, 26 Oct 2023 15:52:10 +0000
Message-ID: <263555.rc1373394461@nixpkgs.nixlore.dev>
In-Reply-To: <263555.rc1373203448@nixpkgs.nixlore.dev>
References: <263555@nixpkgs.nixlore.dev> <263555.rc1373203448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263555#discussion_r1373394461
X-GitHub-Login: 5aaee9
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
> +          cat "$textPath" > "$out/$name"

Updated and tested, works well!
