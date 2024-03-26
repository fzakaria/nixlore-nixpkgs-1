From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic-client: init at unstable-2024-02-08
Date: Tue, 26 Mar 2024 19:42:50 +0000
Message-ID: <274481.rc1539996933@nixpkgs.nixlore.dev>
In-Reply-To: <274481.patch.495613d5552b@nixpkgs.nixlore.dev>
References: <274481@nixpkgs.nixlore.dev> <274481.patch.495613d5552b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274481#discussion_r1539996933
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/attic-client/package.nix b/pkgs/by-name/at/attic-client/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  ATTIC_DISTRIBUTOR = "attic";
> +
> +  # Workaround for https://github.com/NixOS/nixpkgs/issues/166205
> +  env = lib.optionalAttrs stdenv.cc.isClang {
> +    NIX_LDFLAGS = "-l${stdenv.cc.libcxx.cxxabi.libName}";
> +  };
> +

```suggestion
```

You don't need this anymore with this PR being merged: https://github.com/NixOS/nixpkgs/pull/292043

Don't forget to rebase your PR against master regularly :)
