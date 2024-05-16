From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Thu, 16 May 2024 09:13:08 +0000
Message-ID: <311299.rc1602932902@nixpkgs.nixlore.dev>
In-Reply-To: <311299.patch.083f211783ca@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev> <311299.patch.083f211783ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#discussion_r1602932902
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/php/default.nix b/pkgs/pkgs-lib/formats/php/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +        "set" = attrs value;
> +        "list" = list value;
> +      }
> +      .${builtins.typeOf value} or
> +        (abort "should never happen: unknown value type ${builtins.typeOf value}");
> +
> +    escapeSingleQuotedString = lib.escape [ "'" "\\" ];
> +    string = value: "'${escapeSingleQuotedString value}'";

I'd appreciate a link to https://www.php.net/manual/en/language.types.string.php#language.types.string.syntax.single, which shows why this is correct :)
