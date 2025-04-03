From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages: prevent incorrect package definitions
Date: Thu, 03 Apr 2025 09:45:50 +0000
Message-ID: <394838.rc2026614928@nixpkgs.nixlore.dev>
In-Reply-To: <394838.patch.f42cd833c14d@nixpkgs.nixlore.dev>
References: <394838@nixpkgs.nixlore.dev> <394838.patch.f42cd833c14d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394838#discussion_r2026614928
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -33,6 +33,31 @@ in
>    ### Deprecated aliases - for backward compatibility
>  
>  mapAliases ({
> +  # Prevent incorrect Python packaging attempts.
> +  # Note: `{ python3, python3Packages, ... }: with python3Packages; [ ... python3 ]` still works, since `with` has lower priority.
> +  pythonPackages = throw "do not use pythonPackages when building Python packages, specify each used package as a separate argument"; # do not remove

Does `pythonPackages` have to be included?

I know that its usage breaks cross-compilation because callPackage won't resolve native packages (which can be sidestepped by buildPackages), but on the other hand, right now, it is the easiest way to implement data-driven package definitions.

We have Nix and flakes only as a secondary environment, and thus, I have to make sure that for some developers, it is out of the way. We take dependencies from pyproject.toml and generate packages based on that. Recently, I extracted that logic to a shared repository here: https://gitlab.com/Cynerd/flakepy.

With this, the only option I have is probably to generate a package function with `toFile` and import it. That seems to me like a nasty approach where data could easily leak to the code and cause issues.


As a side note this doesn't work correctly as you get `Alias pythonPackages is still in python-packages.nix` instead of this error.
