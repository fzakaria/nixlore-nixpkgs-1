From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] via: add support for darwin
Date: Mon, 21 Apr 2025 12:44:51 +0000
Message-ID: <375885.rc2052344440@nixpkgs.nixlore.dev>
In-Reply-To: <375885.patch.e33c930bb7ac@nixpkgs.nixlore.dev>
References: <375885@nixpkgs.nixlore.dev> <375885.patch.e33c930bb7ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375885#discussion_r2052344440
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/via/build-from-appimage.nix b/pkgs/by-name/vi/via/build-from-appimage.nix
> @@ -0,0 +1,41 @@
> [...]
> +    cp -r ${appimageContents}/usr/share/icons $out/share
> +
> +    mkdir -p $out/etc/udev/rules.d
> +    echo 'KERNEL=="hidraw*", SUBSYSTEM=="hidraw", MODE="0666", TAG+="uaccess", TAG+="udev-acl"' > $out/etc/udev/rules.d/92-viia.rules
> +  '';
> +
> +  meta = metaCommon // {
> +    platforms = with lib.platforms; linux;

merge attrs with platforms here cause the platforms was overridden, the `metaCommon.platforms` was never used. I would recommend declarative all metadata directly, including `mainProgram`.


Merging attrs with platforms here overrides the original `metaCommon.platforms`, so `metaCommon.platforms` is never actually used.
I’d recommend declaring all metadata explicitly, including `platforms` and `mainProgram`.
