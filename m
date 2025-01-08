From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/manual: replace bad advice about package options and overlays
Date: Wed, 08 Jan 2025 13:19:23 +0000
Message-ID: <371513.rc1907171545@nixpkgs.nixlore.dev>
In-Reply-To: <371513.patch.ce02ad25edef@nixpkgs.nixlore.dev>
References: <371513@nixpkgs.nixlore.dev> <371513.patch.ce02ad25edef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371513#discussion_r1907171545
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-declarations.section.md b/nixos/doc/manual/development/option-declarations.section.md
> @@ -99,7 +99,7 @@ mkPackageOption pkgs "name" { default = [ "path" "in" "pkgs" ]; example = "liter
>  
>  Creates an Option attribute set for an option that specifies the package a module should use for some purpose.
>  
> -**Note**: You shouldn’t necessarily make package options for all of your modules. You can always overwrite a specific package throughout nixpkgs by using [nixpkgs overlays](https://nixos.org/manual/nixpkgs/stable/#chap-overlays).
> +**Note**: You should make package options for all of your modules, where applicable. While one can always overwrite a specific package throughout nixpkgs by using [nixpkgs overlays](https://nixos.org/manual/nixpkgs/stable/#chap-overlays), they slow down nixpkgs evaluation significantly and are harder to debug when issues arise.

I am no native speaker, but I think the combination of "for all of" and "where applicable" feels a bit self-contradicting 
```suggestion
**Note**: You should make package options for your modules, where applicable. While one can always overwrite a specific package throughout nixpkgs by using [nixpkgs overlays](https://nixos.org/manual/nixpkgs/stable/#chap-overlays), they slow down nixpkgs evaluation significantly and are harder to debug when issues arise.
```

Otherwise LGTM, thank you for caring!
