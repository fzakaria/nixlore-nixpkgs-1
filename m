From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.ini: expose INI atom from all ini formats
Date: Mon, 18 Nov 2024 14:31:48 +0000
Message-ID: <354800.rc1846690044@nixpkgs.nixlore.dev>
In-Reply-To: <354800.patch.6b53949b0cbe@nixpkgs.nixlore.dev>
References: <354800@nixpkgs.nixlore.dev> <354800.patch.6b53949b0cbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354800#discussion_r1846690044
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -200,17 +200,19 @@ rec {
> [...]
> -        in attrsOf (attrsOf (either atom (attrsOf atom)));
> -
> -        generate = name: value: pkgs.writeText name (lib.generators.toGitINI value);
> -      };
> +        in
> +        {
> +          type = attrsOf (attrsOf (either atom (attrsOf atom)));
> +          inherit atom;


```suggestion
         lib.types.atom = atom;
```
