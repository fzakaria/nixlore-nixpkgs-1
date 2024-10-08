From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Tue, 08 Oct 2024 11:05:25 +0000
Message-ID: <334680.rc1791669013@nixpkgs.nixlore.dev>
In-Reply-To: <334680.patch.4432827b76e5@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev> <334680.patch.4432827b76e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#discussion_r1791669013
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types/record.nix b/lib/types/record.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +  record =
> +    {
> +      fields ? { },
> +      optionalFields ? { },
> +      wildcard ? null,
> +    }@args:
> +    # TODO: assert that at least one arg is provided, i.e. args != { }

```suggestion
```

Probably not worth checking. `record { fields = { }; }` isn't better than `record { }`.
Both are basically `enum [ { } ]`, and that's fine.
