From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Thu, 18 Jul 2024 22:27:33 +0000
Message-ID: <328272.rc1683568977@nixpkgs.nixlore.dev>
In-Reply-To: <328272.rc1683564319@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev> <328272.rc1683564319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#discussion_r1683568977
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
> @@ -1,1032 +1,11 @@
> [...]
> +  derive,
> +}:
> +let
> +  derive2 = derive { biocVersion = "3.19"; };
> +in
> +lib.mapAttrs (k: v: derive2 (v // { depends = lib.map (name: self.${name}) v.depends; })) (
> +  lib.importJSON ./bioc-annotation-packages.json
> +)

One thing is that we don't have access to `lib.` in that outer scope. Though we can just chain `builtins.readFile` and `builtins.fromJSON` to not have to depend on lib.
