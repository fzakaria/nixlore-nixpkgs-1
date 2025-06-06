From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Fri, 06 Jun 2025 23:34:23 +0000
Message-ID: <413892.rc2133074413@nixpkgs.nixlore.dev>
In-Reply-To: <413892.patch.a3c1ac6af039@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev> <413892.patch.a3c1ac6af039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#discussion_r2133074413
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
> @@ -39,6 +39,64 @@ let
>      #   { file = "module location"; value = <path/to/doc.xml>; }
>      merge = loc: defs: defs;
>    };
> +
> +  /**
> +    Custom type for `meta.tests` option.

This is kinda redundant given the name & context, however many of the other custom types in this file describe how the value is merged; e.g.
```
# Returns tuples of
#   { file = "module location"; value = <path/to/doc.xml>; }
```
and
```
# Returns list of
#   { "module-file" = [
#        "maintainer1 <first@nixos.org>"
#        "maintainer2 <second@nixos.org>" ];
#   }
```
Something like that may be more useful here :slightly_smiling_face:
