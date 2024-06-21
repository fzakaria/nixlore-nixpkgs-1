From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: use `enableUnfree` in name + description
Date: Fri, 21 Jun 2024 22:01:04 +0000
Message-ID: <321405.rc1649462604@nixpkgs.nixlore.dev>
In-Reply-To: <321405.patch.7071c2050c64@nixpkgs.nixlore.dev>
References: <321405@nixpkgs.nixlore.dev> <321405.patch.7071c2050c64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321405#discussion_r1649462604
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -63,52 +60,53 @@ buildDotnetModule rec {
> [...]
> -      '';
> -    };
> +    tests =
> +      lib.attrsets.mapAttrs
> +        (
> +          tname: args:
> +          runCommand "${pname}-test-${tname}" { } ''
> +            ${lib.getExe nexusmods-app} ${args}

I like the simpler way to get the executable. :+1:
