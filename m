From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wikiman: package sources
Date: Thu, 05 Jun 2025 22:41:56 +0000
Message-ID: <414346.rc2130744707@nixpkgs.nixlore.dev>
In-Reply-To: <414346.patch.aa9a75dda6cb@nixpkgs.nixlore.dev>
References: <414346@nixpkgs.nixlore.dev> <414346.patch.aa9a75dda6cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414346#discussion_r2130744707
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wikiman/package.nix b/pkgs/by-name/wi/wikiman/package.nix
> @@ -26,14 +27,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>    patches = [ ./fix-paths.patch ];
>  
> +  # Allow wikiman to use symlinked sources
> +  postPatch = ''
> +    substituteInPlace wikiman.sh sources/*.sh --replace-fail '-type f' '-type f,l'

Don't want to be a nuisance (I swear 😅 ) but this formatting change seems much more readable to me

```suggestion
    substituteInPlace wikiman.sh sources/*.sh \
      --replace-fail '-type f' '-type f,l'
```
