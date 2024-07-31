From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] forgejo: refactor to support multiple versions, 7.0.5 -> 8.0.0, forgejo-lts: init at 7.0.6
Date: Wed, 31 Jul 2024 11:25:52 +0000
Message-ID: <331187.rc1698348647@nixpkgs.nixlore.dev>
In-Reply-To: <331187.patch.e271e748c996@nixpkgs.nixlore.dev>
References: <331187@nixpkgs.nixlore.dev> <331187.patch.e271e748c996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331187#discussion_r1698348647
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -66,7 +66,7 @@ in
>      services.forgejo = {
>        enable = mkEnableOption "Forgejo, a software forge";
>  
> -      package = mkPackageOption pkgs "forgejo" { };
> +      package = mkPackageOption pkgs "forgejo-lts" { };

```suggestion
      package = mkPackageOption pkgs "Forgejo" { default = [ "forgejo-lts" ]; };
```
