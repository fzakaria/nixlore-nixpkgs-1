From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitbox-bridge: add systemd service and udev rule for linux distributions
Date: Fri, 21 Mar 2025 17:15:01 +0000
Message-ID: <391415.rc2008002154@nixpkgs.nixlore.dev>
In-Reply-To: <391415.patch.da388d364496@nixpkgs.nixlore.dev>
References: <391415@nixpkgs.nixlore.dev> <391415.patch.da388d364496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391415#discussion_r2008002154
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

De we have to maintain the udev rules ourselves, on Nixpkgs? Does upstream not provide these in their repo? 

EDIT: Looks like we can copy these from the src. https://github.com/BitBoxSwiss/bitbox-bridge/blob/63385207a0fb37f9bd7f0ff351214981a9b76d75/bitbox-bridge/release/linux/hid-digitalbitbox.rules
