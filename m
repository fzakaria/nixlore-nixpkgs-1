From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Nixpkgs entrypoint lib, `<flake>.lib.nixpkgs.configure`, `(import <nixpkgs>).configure`
Date: Mon, 28 Apr 2025 06:02:43 +0000
Message-ID: <402298.rc2062939328@nixpkgs.nixlore.dev>
In-Reply-To: <402298.rc2062658870@nixpkgs.nixlore.dev>
References: <402298@nixpkgs.nixlore.dev> <402298.rc2062658870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402298#discussion_r2062939328
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -94,7 +94,18 @@
> [...]
> +      ) // {
> +        /**
> +          This is the Nixpkgs entrypoint library, also known as `nixpkgs.lib.nixpkgs`.
> +          Historically, the Nixpkgs package set has only been handled by means of `pkgs`, the conventional name for the return value of the function that produces a configured package set.
> +          However, not everything that is specific to Nixpkgs is _relative_ to the _configured_ package set.
> +
> +          This library is specifically for un-configured things such as the `configure` function, which is used to produce the configured package set.
> +          Other functions and values that relate to packages without referring to instantiated packages can be added here too.

Not *really* but it works with `:doc` in the repl.
Something about adding functions is more the topic of an internal `#` comment.
