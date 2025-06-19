From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iwd: 3.8 -> 3.9 and fix error msg in the system log
Date: Thu, 19 Jun 2025 12:19:54 +0000
Message-ID: <418124.rc2156884237@nixpkgs.nixlore.dev>
In-Reply-To: <418124.patch.b6596b40bb4b@nixpkgs.nixlore.dev>
References: <418124@nixpkgs.nixlore.dev> <418124.patch.b6596b40bb4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418124#discussion_r2156884237
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iw/iwd/package.nix b/pkgs/by-name/iw/iwd/package.nix
> @@ -13,16 +13,22 @@
> [...]
> -  version = "3.8";
> +  version = "3.9";
>  
>    src = fetchgit {
>      url = "https://git.kernel.org/pub/scm/network/wireless/iwd.git";
> -    rev = version;
> -    hash = "sha256-BNGXOiyV+aTHym4EBStVdQ0XekmkFEyx7PqmlG8HcVc=";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
