From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Tue, 18 Jun 2024 20:13:40 +0000
Message-ID: <318712.rc1645003120@nixpkgs.nixlore.dev>
In-Reply-To: <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev> <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#discussion_r1645003120
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +            parsed
> +          else
> +            throw "0x${hex} is not valid u16 integer";
> +      in
> +      assert lib.asserts.assertMsg (
> +        builtins.length addr == 8
> +      ) "_parseNormalized expected to recieve normalized IPv6 address";
> +      builtins.map (el: u16FromHexStr el) addr;

```suggestion
      builtins.map (piece: u16FromHexStr piece) addr;
```

We should keep the same language everywhere to avoid confusion.
