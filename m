From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: fix make unit failed when unit too large
Date: Thu, 26 Oct 2023 13:41:44 +0000
Message-ID: <263555.rc1373203448@nixpkgs.nixlore.dev>
In-Reply-To: <263555.patch.c1ae82f448b1@nixpkgs.nixlore.dev>
References: <263555@nixpkgs.nixlore.dev> <263555.patch.c1ae82f448b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263555#discussion_r1373203448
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
> +          cat "$textPath" > "$out/$name"

```suggestion
          mv "$textPath" "$out/$name"
```

`trivialBuilders.writeTextFile`[^1] uses `passAsFile = [ "text" ];` as well, but instead of `cat` redirecting or `cp`, it simply uses `mv`.
I believe this should be preferred here as well.

`nixosTests.systemd` pass with either solution though :)

[^1]: https://github.com/NixOS/nixpkgs/blob/280e17b0d73f65a9dc280d1c4c7c872d756ead70/pkgs/build-support/trivial-builders/default.nix#L159
