From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] udev: select by config.withSystemd
Date: Sat, 10 May 2025 17:28:10 +0000
Message-ID: <405551.rc2083252970@nixpkgs.nixlore.dev>
In-Reply-To: <405551.patch.d882504d0acf@nixpkgs.nixlore.dev>
References: <405551@nixpkgs.nixlore.dev> <405551.patch.d882504d0acf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405551#discussion_r2083252970
X-GitHub-Login: alyssais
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

Does this even work with non-systemd udev implementations?  They don't provide udevadm — won't that be a problem?
