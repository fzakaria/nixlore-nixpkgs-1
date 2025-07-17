From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable Virtualbox guest additions for AARCH64
Date: Thu, 17 Jul 2025 15:00:28 +0000
Message-ID: <420556.rc2213597510@nixpkgs.nixlore.dev>
In-Reply-To: <420556.patch.081fb2099338@nixpkgs.nixlore.dev>
References: <420556@nixpkgs.nixlore.dev> <420556.patch.081fb2099338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420556#discussion_r2213597510
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
> @@ -76,13 +77,17 @@ stdenv.mkDerivation (finalAttrs: {
>      rm -r src/libs/zlib*/
>    '';
>  
> +  # Apply fix for: https://www.virtualbox.org/ticket/22397
> +  patches = if stdenv.hostPlatform.isAarch64 then [ ./guest-additions-aarch64-fix.patch ] else [ ];

```suggestion
  patches = lib.optional stdenv.hostPlatform.isAarch64  ./guest-additions-aarch64-fix.patch;
```
or
```suggestion
  patches = lib.optionals stdenv.hostPlatform.isAarch64 [  ./guest-additions-aarch64-fix.patch ];
```
