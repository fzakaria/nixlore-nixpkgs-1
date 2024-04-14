From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.Rhisat2: fix build
Date: Sun, 14 Apr 2024 13:05:27 +0000
Message-ID: <302192.rc1564716690@nixpkgs.nixlore.dev>
In-Reply-To: <302192.patch.ec81fe00d909@nixpkgs.nixlore.dev>
References: <302192@nixpkgs.nixlore.dev> <302192.patch.ec81fe00d909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302192#discussion_r1564716690
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1150,6 +1151,14 @@ let
>        '';
>      });
>  
> +    # backported patch from 1.9
> +    Rhisat2= old.Rhisat2.overrideAttrs (attrs: {
> +      patches = [ ./patches/Rhisat2.patch ];

```suggestion
      patches = [ (fetchpatch {
        url = "https://github.com/fmicompbio/Rhisat2/commit/a0f27b018831b39f080f99e6db8a4b876fd56fc3.patch";
        sha256 = "sha256-FbYkP/WFmbfQmxArkHgushgVgY0XSypbK8Z5ivQK8k4=";
      ) ];
```
