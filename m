From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Mon, 17 Jun 2024 14:40:55 +0000
Message-ID: <318712.rc1642929849@nixpkgs.nixlore.dev>
In-Reply-To: <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev> <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#discussion_r1642929849
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +          then
> +            parsed
> +          else
> +            throw "0x${hex} is not valid u16 integer";
> +      in
> +      assert lib.asserts.assertMsg (
> +        builtins.length addr == 8
> +      ) "_parseNormalized expected to recieve normalized IPv6 address";

```suggestion
      ) "_parseNormalized expects a normalized IPv6 address";
```

But what does "normalized" in this case even mean? I don't think the function name matches its purpose well.
