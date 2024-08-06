From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.dunai: unbreak
Date: Tue, 06 Aug 2024 10:55:33 +0000
Message-ID: <332484.rc1705331932@nixpkgs.nixlore.dev>
In-Reply-To: <332484.patch.7669602fd2bf@nixpkgs.nixlore.dev>
References: <332484@nixpkgs.nixlore.dev> <332484.patch.7669602fd2bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332484#discussion_r1705331932
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -19,6 +19,9 @@ in
>  with haskellLib;
>  
>  self: super: {
> +  # enable list-transformer, jailbreaking is necessary until next release >0.13.0: https://github.com/ivanperez-keera/dunai/issues/427
> +  dunai = doJailbreak (addBuildDepend self.list-transformer (appendConfigureFlag "-flist-transformer" super.dunai));

```suggestion
  dunai = doJailbreak (addBuildDepend self.list-transformer (enableCabalFlag "list-transformer" super.dunai));
```
