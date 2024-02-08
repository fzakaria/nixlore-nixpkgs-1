From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Thu, 08 Feb 2024 20:59:56 +0000
Message-ID: <279789.rc1483583967@nixpkgs.nixlore.dev>
In-Reply-To: <279789.patch.eb6459a233c5@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.patch.eb6459a233c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1483583967
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linuxhw-edid-fetcher/package.nix b/pkgs/by-name/li/linuxhw-edid-fetcher/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    (builtins.concatStringsSep "\n")
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin"
> +    ln -s "$fetch" "$out/bin/"
> +    ${lib.optionalString (displays != { }) ''
> +      install -Dm 444 *.bin -t "$out/lib/firmware/edid"

Most Linux CLIs (and especially GNU ones) expect the positional arguments *last.* Also, it's hard to know what the `D`, `m`, and `t` flags mean unless you're very familiar with this command, so I'd recommend using the long options (where available). Taken together:

```suggestion
      install -D --mode=444 --target-directory="$out/lib/firmware/edid" *.bin
```

(unfortunately, there's no long option for `-D`.)
