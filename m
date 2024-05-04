From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud-client-bin: init at 3.13.0
Date: Sat, 04 May 2024 23:14:44 +0000
Message-ID: <308426.rc1590177753@nixpkgs.nixlore.dev>
In-Reply-To: <308426.patch.78d7178372df@nixpkgs.nixlore.dev>
References: <308426@nixpkgs.nixlore.dev> <308426.patch.78d7178372df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308426#discussion_r1590177753
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextcloud-client-bin/package.nix b/pkgs/by-name/ne/nextcloud-client-bin/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/nextcloud-releases/desktop/releases/download/v${finalAttrs.version}/Nextcloud-${finalAttrs.version}.pkg";
> +    hash = "sha256-xqrOJxkFCQcTN7N0ZEjT85zn+u/o/fJUMZdaMBizls0=";
> +  };
> +
> +  unpackPhase = ''
> +      7z x $src
> +      bsdtar -xf Payload~

```suggestion
    7z x $src
    bsdtar -xf Payload~
```
