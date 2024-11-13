From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reduce warning spam from `nix search`
Date: Wed, 13 Nov 2024 00:17:14 +0000
Message-ID: <355271.rc1839056837@nixpkgs.nixlore.dev>
In-Reply-To: <355271.rc1837786447@nixpkgs.nixlore.dev>
References: <355271@nixpkgs.nixlore.dev> <355271.rc1837786447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355271#discussion_r1839056837
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -206,4 +206,40 @@ in
> [...]
> +    {
> +      myPackage = wrapWithWarn "myPackage has been renamed to my-package" my-package;
> +    }
> +    ```
> +
> +    :::
> +  */
> +  wrapWithWarn =

I've switched to `warnOnInstantiate` at least for now, I agree that starting with `warn` is nice.
