From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azote: init at 1.12.9
Date: Sun, 02 Jun 2024 15:15:57 +0000
Message-ID: <315453.rc1623482595@nixpkgs.nixlore.dev>
In-Reply-To: <315453.patch.ee7d4a595b76@nixpkgs.nixlore.dev>
References: <315453@nixpkgs.nixlore.dev> <315453.patch.ee7d4a595b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315453#discussion_r1623482595
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azote/package.nix b/pkgs/by-name/az/azote/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +          "${lib.getExe swaybg} -o"
> +    '')
> +    + (lib.optionalString x11Support ''
> +      substituteInPlace ./azote/main.py \
> +        --replace-fail \
> +          "command = \"feh --bg-{}\".format(mode)" \
> +          "command = \"${lib.getExe feh} --bg-{}\".format(mode)"
> +    '');

```suggestion
    lib.optionalString waylandSupport ''
      substituteInPlace ./azote/main.py \
        --replace-fail \
          "batch_content = ['#!/usr/bin/env bash', 'pkill swaybg']" \
          "batch_content = ['#!/usr/bin/env bash', '${lib.getExe' procps "pkill"} swaybg']" \
        --replace-fail \
          "swaybg -o" \
          "${lib.getExe swaybg} -o"
    ''
    + lib.optionalString x11Support ''
      substituteInPlace ./azote/main.py \
        --replace-fail \
          "command = \"feh --bg-{}\".format(mode)" \
          "command = \"${lib.getExe feh} --bg-{}\".format(mode)"
    '';
```
