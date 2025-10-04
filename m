From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] config.boot.loader: Add timestampFormat
Date: Sat, 04 Oct 2025 13:15:16 +0000
Message-ID: <366958.rc2403970160@nixpkgs.nixlore.dev>
In-Reply-To: <366958.patch.53107da21ced@nixpkgs.nixlore.dev>
References: <366958@nixpkgs.nixlore.dev> <366958.patch.53107da21ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366958#discussion_r2403970160
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -397,6 +397,7 @@ in
>            replacements = {
>              python3 = pkgs.python3.withPackages (python-packages: [ python-packages.psutil ]);
>              configPath = limineInstallConfig;
> +            inherit (config.boot.loader) timestampFormat;

There's is no need for this in limine and refind. You need to pass it from here.

https://github.com/NixOS/nixpkgs/blob/50f31a3a8f7b4ea92950005f134b175a6fb348cb/nixos/modules/system/boot/loader/limine/limine.nix#L10-L36
