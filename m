From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia.withPackages: expose the version on the derivation
Date: Sat, 30 Nov 2024 08:00:48 +0000
Message-ID: <360303.rc1864154845@nixpkgs.nixlore.dev>
In-Reply-To: <360303.patch.fb35df9f914a@nixpkgs.nixlore.dev>
References: <360303@nixpkgs.nixlore.dev> <360303.patch.fb35df9f914a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360303#discussion_r1864154845
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
> @@ -167,6 +167,7 @@ runCommand "julia-${julia.version}-env" {
>  
>    inherit julia;
>    inherit juliaWrapped;
> +  version = julia.version;
>    meta = julia.meta;

Would be nice to also inherit pname a switch over to use inherit.


```suggestion
   inherit (julia) version pname meta;
```
