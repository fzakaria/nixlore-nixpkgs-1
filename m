From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reduce warning spam from `nix search`
Date: Tue, 12 Nov 2024 09:44:11 +0000
Message-ID: <355271.rc1837786447@nixpkgs.nixlore.dev>
In-Reply-To: <355271.patch.cf9805af62a0@nixpkgs.nixlore.dev>
References: <355271@nixpkgs.nixlore.dev> <355271.patch.cf9805af62a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355271#discussion_r1837786447
X-GitHub-Login: roberth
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

I'm ok for this to be top level in `lib`, but then a slightly more specific name would be nice.
Starting with `warn` makes it more discoverable in the repl.
How about `warnOnInstantiate` or `warnOutputs`?
(well, depends on the outcome of the other comment - maybe skip this one for now)
