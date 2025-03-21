From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitbox-bridge: add systemd service and udev rule for linux distributions
Date: Fri, 21 Mar 2025 18:01:24 +0000
Message-ID: <391415.rc2008073428@nixpkgs.nixlore.dev>
In-Reply-To: <391415.rc2008000836@nixpkgs.nixlore.dev>
References: <391415@nixpkgs.nixlore.dev> <391415.rc2008000836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391415#discussion_r2008073428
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

Another option would be is to use the upstream systemd service file and patch it during postPatch.

https://github.com/BitBoxSwiss/bitbox-bridge/blob/63385207a0fb37f9bd7f0ff351214981a9b76d75/bitbox-bridge/release/linux/bitbox-bridge.service
