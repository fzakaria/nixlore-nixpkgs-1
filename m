From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] udev: select by config.withSystemd
Date: Sat, 10 May 2025 17:56:06 +0000
Message-ID: <405551.rc2083258153@nixpkgs.nixlore.dev>
In-Reply-To: <405551.rc2083248464@nixpkgs.nixlore.dev>
References: <405551@nixpkgs.nixlore.dev> <405551.rc2083248464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405551#discussion_r2083258153
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12076,7 +12076,11 @@ with pkgs;
>      withUkify = true;
>    };
>  
> -  udev = if lib.meta.availableOn stdenv.hostPlatform systemdLibs then systemdLibs else libudev-zero;
> +  udev =
> +    if (lib.meta.availableOn stdenv.hostPlatform systemdLibs) && (config.withSystemd or true) then

@ehmry I don’t know what you mean. Since when do we condition on arbitrary keys in `config` that aren’t documented or defined within the main attrset with a default and a description?
