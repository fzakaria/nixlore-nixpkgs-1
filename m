From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitbox-bridge: add systemd service and udev rule for linux distributions
Date: Fri, 21 Mar 2025 19:28:29 +0000
Message-ID: <391415.rc2008210288@nixpkgs.nixlore.dev>
In-Reply-To: <391415.rc2008002154@nixpkgs.nixlore.dev>
References: <391415@nixpkgs.nixlore.dev> <391415.rc2008002154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391415#discussion_r2008210288
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox-bridge/package.nix b/pkgs/by-name/bi/bitbox-bridge/package.nix
> @@ -34,6 +34,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      libudev-zero
>    ];
>  
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    mkdir -p $out/lib/systemd/user
> +    substitute ${./bitbox-bridge.service} $out/lib/systemd/user/bitbox-bridge.service \
> +      --subst-var-by bitbox-bridge $out/bin/bitbox-bridge
> +    install -Dt $out/lib/udev/rules.d ${./rules.d}/*

Perhaps something like this?

https://github.com/JohnRTitor/nixpkgs/blob/f7d7dea5d6d953214ec01e073e959532af7869cd/pkgs/applications/system/coolercontrol/coolercontrol-liqctld.nix#L25

And do it for both systemd and udev rules.
