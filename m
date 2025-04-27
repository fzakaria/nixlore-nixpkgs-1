From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Nixpkgs entrypoint lib, `<flake>.lib.nixpkgs.configure`, `(import <nixpkgs>).configure`
Date: Sun, 27 Apr 2025 15:26:11 +0000
Message-ID: <402298.rc2062658870@nixpkgs.nixlore.dev>
In-Reply-To: <402298.patch.3930c9f69e78@nixpkgs.nixlore.dev>
References: <402298@nixpkgs.nixlore.dev> <402298.patch.3930c9f69e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402298#discussion_r2062658870
X-GitHub-Login: wolfgangwalther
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

```suggestion
          Other functions and values that relate to packages without referring to instantiated packages can be added here, too.
```
Is this the right place for the comment, though? The place to *add* more functions is not here, but in `pkgs/abs/default.nix`, right? i.e. the functions should be part of `lib.nixpkgs.<new_function>`, right?

Seems like the whole big comment would be better off at the top of `abs/default.nix`?
