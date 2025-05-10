From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] udev: select by config.withSystemd
Date: Sat, 10 May 2025 17:06:52 +0000
Message-ID: <405551.rc2083248464@nixpkgs.nixlore.dev>
In-Reply-To: <405551.patch.adc5397870be@nixpkgs.nixlore.dev>
References: <405551@nixpkgs.nixlore.dev> <405551.patch.adc5397870be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405551#discussion_r2083248464
X-GitHub-Login: ghost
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

@winterqt `config.systemd` is defined here. It's not necessary to add it to the `config` attrset and doing so would increase the scope of this PR and wedge it.
