From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 21:45:37 +0000
Message-ID: <406740.rc2124983048@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124983048
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/schema.nix b/pkgs/development/cuda-modules/_cuda/db/schema.nix
> @@ -0,0 +1,608 @@
> [...]
> +                let
> +                  licenseNames = builtins.attrNames config.license.shortName;
> +                in
> +                enum licenseNames // { merge = mergeByLength lib.stringLength; }
> +              )
> +              {
> +                description = "`∷ PName ⇒ LicenseShortName`";
> +              };

```suggestion
            let
              licenseNames = builtins.attrNames config.license.shortName;
            in
            mkColumnOption index
              (enum licenseNames // { merge = mergeByLength lib.stringLength; })
              { description = "`∷ PName ⇒ LicenseShortName`"; };
```
