From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Mon, 31 Mar 2025 10:49:11 +0000
Message-ID: <370444.rc2020816791@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r2020816791
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/options.nix b/nixos/modules/system/vars/options.nix
> @@ -0,0 +1,185 @@
> [...]
> +              default = [ ];
> +            };
> +            files = lib.mkOption {
> +              description = ''
> +                A set of files to generate.
> +                The generator 'script' is expected to produce exactly these files under $out.
> +              '';
> +              defaultText = "attrs of files";

```suggestion
              defaultText = literalMD "attrs of files";
```

Not sure.
