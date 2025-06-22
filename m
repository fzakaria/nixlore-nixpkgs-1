From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules.nixosTest.setPackage: init
Date: Sun, 22 Jun 2025 20:31:27 +0000
Message-ID: <299542.rc2160480394@nixpkgs.nixlore.dev>
In-Reply-To: <299542.rc2114054440@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev> <299542.rc2114054440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542#discussion_r2160480394
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -2,10 +2,31 @@
> [...]
> +      - or `{ options, ... }:` when invoking `extendModules`.
> +    */
> +    opt:
> +    /**
> +      Function from the old value to the new definition, which will be wrapped with `mkOverride`.
> +    */
> +    f:
> +    lib.mkOverride (opt.highestPrio - 1) (f opt.value);

Not sure about the name.. but I needed "override existing option" already as well, when prototyping a module-based system argument for https://github.com/NixOS/nixpkgs/pull/402298#issuecomment-2833508751. Good thing.
