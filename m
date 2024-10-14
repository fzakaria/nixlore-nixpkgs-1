From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: avoid rebuilding the initrd every time the etc contents change
Date: Mon, 14 Oct 2024 13:28:35 +0000
Message-ID: <340722.rc1799514422@nixpkgs.nixlore.dev>
In-Reply-To: <340722.rc1797781346@nixpkgs.nixlore.dev>
References: <340722@nixpkgs.nixlore.dev> <340722.rc1797781346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340722#discussion_r1799514422
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
> @@ -34,11 +34,28 @@
>          mounts = [
>            {
>              where = "/run/etc-metadata";
> -            what = "/sysroot${config.system.build.etcMetadataImage}";
> +            what = "/tmp/etc-metadata-image";

I really don't like the separate service but I guess it's the best solution for now.
