From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.covidsymptom: fix build
Date: Tue, 11 Jun 2024 11:30:23 +0000
Message-ID: <317033.rc1634690162@nixpkgs.nixlore.dev>
In-Reply-To: <317033.patch.cf567da3711e@nixpkgs.nixlore.dev>
References: <317033@nixpkgs.nixlore.dev> <317033.patch.cf567da3711e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317033#discussion_r1634690162
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1402,6 +1402,10 @@ let
>        ];
>      });
>  
> +    covidsymptom = old.covidsymptom.overrideAttrs (attrs: {
> +      patches = [ ./patches/covidsymptom.patch ];

```suggestion
      preConfigure = "rm R/covidsymptomdata.R";
```
Would this work? It's smaller than bundling a patch.
