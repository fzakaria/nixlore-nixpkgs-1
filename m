From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitbox-bridge: add systemd service and udev rule for linux distributions
Date: Fri, 21 Mar 2025 18:47:49 +0000
Message-ID: <391415.rc2008149489@nixpkgs.nixlore.dev>
In-Reply-To: <391415.rc2008000836@nixpkgs.nixlore.dev>
References: <391415@nixpkgs.nixlore.dev> <391415.rc2008000836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391415#discussion_r2008149489
X-GitHub-Login: izelnakri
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

> Installing systemd service manually is a bad idea. Please use the module system. systemd.user.services suboptions should be what you are looking for.

I'm planning to do this as I mentioned in a separate PR. This PR adds this functionality for the ones who don't use `NixOS`. What would be your specific solution for implementing this functionality with `systemd.user.services` for people who don't use NixOS(archlinux with home-manager or MacOS etc.) How would that solution look like specifically?
