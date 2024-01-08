From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix: 1.6.1 -> 1.7
Date: Mon, 08 Jan 2024 15:41:46 +0000
Message-ID: <279600.rc1444855366@nixpkgs.nixlore.dev>
In-Reply-To: <279600.rc1444645574@nixpkgs.nixlore.dev>
References: <279600@nixpkgs.nixlore.dev> <279600.rc1444645574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279600#discussion_r1444855366
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -391,7 +391,42 @@ self: super: {
> [...]
> +    };
> +    postUnpack = "sourceRoot=$sourceRoot/cachix";
> +  }) (lib.pipe
> +        (super.cachix.override {
> +          nix = self.hercules-ci-cnix-store.nixPackage;
> +        })
> +        [
> +         (addBuildTool self.hercules-ci-cnix-store.nixPackage)

Note that this PR doesn't change this part, so I'm going to merge. Happy to fix cross compilation if you help me how :)
