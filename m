From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.service-identity: 24.1.0 -> 24.2.0
Date: Sun, 05 Jan 2025 08:08:13 +0000
Message-ID: <370959.c2571540425@nixpkgs.nixlore.dev>
In-Reply-To: <370959@nixpkgs.nixlore.dev>
References: <370959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370959#issuecomment-2571540425
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This one is required for pyopenssl to work e.g. in twisted/buildbot
> 
> I don't understand?
> 
> Is this what you want?
> 
> ```diff
> diff --git a/pkgs/development/tools/continuous-integration/buildbot/default.nix b/pkgs/development/tools/continuous-integration/buildbot/default.nix
> index 6a5da56092d8..fc0ab09fd0a4 100644
> --- a/pkgs/development/tools/continuous-integration/buildbot/default.nix
> +++ b/pkgs/development/tools/continuous-integration/buildbot/default.nix
> @@ -3,10 +3,25 @@
>    newScope,
>    python3,
>    recurseIntoAttrs,
> +  fetchFromGitHub,
>  }:
>  # Take packages from self first, then python.pkgs (and secondarily pkgs)
>  lib.makeScope (self: newScope (self.python.pkgs // self)) (self: {
> -  python = python3;
> +  python = python3.override {
> +    self = self.python;
> +    packageOverrides = self: super: {
> +      service-identity = super.service-identity.overridePythonAttrs (oldAttrs: {
> +        version = "24.2.0";
> +        src = fetchFromGitHub {
> +          owner = "pyca";
> +          repo = "service-identity";
> +          tag = "24.2.0";
> +          hash = "sha256-onxCUWqGVeenLqB5lpUpj3jjxTM61ogXCQOGnDnClT4=";
> +        };
> +        checkInputs = [ super.pyopenssl ];
> +      });
> +    };
> +  };
>  
>    buildbot-pkg = self.callPackage ./pkg.nix { };
> ```

That would be a workaround. But bumping this dependency still seems like a good idea.
