From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asfa: init at 0.10.0
Date: Sun, 02 Jun 2024 22:37:10 +0000
Message-ID: <316730.rc1623664259@nixpkgs.nixlore.dev>
In-Reply-To: <316730.patch.502b1ac291b5@nixpkgs.nixlore.dev>
References: <316730@nixpkgs.nixlore.dev> <316730.patch.502b1ac291b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316730#discussion_r1623664259
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asfa/package.nix b/pkgs/by-name/as/asfa/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +      # Generate info about all subcommands except for 'help' (which leads to error)
> +      "$out/bin/asfa" --help | awk 'enabled && $1 != "help" { print $1 } /^SUBCOMMANDS:$/ { enabled=1 }' \
> +          | while read -r cmd; do
> +          help2man \
> +              "--version-string=${version}" \
> +              -o "$out/man/man1/asfa-''${cmd}.1" \
> +              "$out/bin/asfa ''${cmd}"

You could use `$var` instead of `''${var}`
This might be better, since less escaping is needed

```suggestion
              -o "$out/man/man1/asfa-$cmd.1" \
              "$out/bin/asfa $cmd"
```
