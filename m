From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Tue, 18 Jun 2024 20:06:06 +0000
Message-ID: <318712.rc1644995965@nixpkgs.nixlore.dev>
In-Reply-To: <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev> <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#discussion_r1644995965
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +          piecesMax = 8;
> +          pieces = lib.strings.splitString ":" addr;
> +          piecesNoEmpty = lib.lists.remove "" pieces;
> +          piecesNoEmptyLen = builtins.length piecesNoEmpty;
> +          emptyCnt = builtins.length pieces - builtins.length piecesNoEmpty;
> +          hasPrefix = lib.strings.hasPrefix doubleColon addr;
> +          hasSuffix = lib.strings.hasSuffix doubleColon addr;
> +          hasInfix = lib.strings.hasInfix doubleColon addr;

I think we should keep it simple and just write "::" over introducing a extra binding, because it makes the code easier to read since you don't have to look up how doubleColon.

```suggestion
          hasPrefix = lib.strings.hasPrefix "::" addr;
          hasSuffix = lib.strings.hasSuffix "::"  addr;
          hasInfix = lib.strings.hasInfix "::" addr;
```
