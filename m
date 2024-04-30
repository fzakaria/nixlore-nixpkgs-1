From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: freebsd13 -> freebsd
Date: Tue, 30 Apr 2024 19:25:06 +0000
Message-ID: <308032.rc1585415014@nixpkgs.nixlore.dev>
In-Reply-To: <308032.patch.266cdd7d3795@nixpkgs.nixlore.dev>
References: <308032@nixpkgs.nixlore.dev> <308032.patch.266cdd7d3795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308032#discussion_r1585415014
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -326,11 +326,7 @@ rec {
> [...]
>      macos    = { execFormat = macho;   families = { inherit darwin; }; name = "darwin"; };
>      ios      = { execFormat = macho;   families = { inherit darwin; }; };
> -    # A tricky thing about FreeBSD is that there is no stable ABI across
> -    # versions. That means that putting in the version as part of the
> -    # config string is paramount.
> -    freebsd12 = { execFormat = elf;     families = { inherit bsd; }; name = "freebsd"; version = 12; };
> -    freebsd13 = { execFormat = elf;     families = { inherit bsd; }; name = "freebsd"; version = 13; };
> +    freebsd = { execFormat = elf;     families = { inherit bsd; }; name = "freebsd"; };

```suggestion
    freebsd  = { execFormat = elf;     families = { inherit bsd; }; name = "freebsd"; };
```
