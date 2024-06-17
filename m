From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Mon, 17 Jun 2024 14:38:52 +0000
Message-ID: <318712.rc1642926712@nixpkgs.nixlore.dev>
In-Reply-To: <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev> <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#discussion_r1642926712
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +        if addr == doubleColon then
> +          builtins.genList (_: "0") piecesMax
> +        else if
> +          emptyCnt != emptyExpected
> +          || (hasInfix && piecesNoEmptyLen >= piecesMax)
> +          || (!hasInfix && piecesNoEmptyLen != piecesMax)
> +        then
> +          throw "${addr} is incorrect IPv6 address"

```suggestion
          throw "${addr} is not a valid IPv6 address"
```

I think that makes the error clearer.
