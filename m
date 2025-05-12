From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] udev: select by config.withSystemd
Date: Mon, 12 May 2025 15:13:44 +0000
Message-ID: <405551.rc2084911284@nixpkgs.nixlore.dev>
In-Reply-To: <405551.rc2083252970@nixpkgs.nixlore.dev>
References: <405551@nixpkgs.nixlore.dev> <405551.rc2083252970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405551#discussion_r2084911284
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

Right, but do the downstream packages' tests that use umockdev actually work with non-systemd udev implementations, or would it make more sense to disable umockdev downstream in that case?
