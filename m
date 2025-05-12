From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] udev: select by config.withSystemd
Date: Mon, 12 May 2025 14:45:29 +0000
Message-ID: <405551.rc2084853064@nixpkgs.nixlore.dev>
In-Reply-To: <405551.rc2083252970@nixpkgs.nixlore.dev>
References: <405551@nixpkgs.nixlore.dev> <405551.rc2083252970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405551#discussion_r2084853064
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umockdev/package.nix b/pkgs/by-name/um/umockdev/package.nix
> @@ -15,11 +15,17 @@
> [...]
>    usbutils,
>    vala,
>    which,
> +  withSystemd ? udev.passthru.features.withSystemd,
>  }:
>  
> +let
> +  udev' = if withSystemd then systemdMinimal else udev;

It's only a testing package and doesn't affect downstream packages at runtime.
