From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: avoid rebuilding the initrd every time the etc contents change
Date: Wed, 16 Oct 2024 09:50:20 +0000
Message-ID: <340722.rc1802767877@nixpkgs.nixlore.dev>
In-Reply-To: <340722.rc1797781346@nixpkgs.nixlore.dev>
References: <340722@nixpkgs.nixlore.dev> <340722.rc1797781346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340722#discussion_r1802767877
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

Not sure if this is a good solution but we could discuss that in a follow up PR. Thanks!
