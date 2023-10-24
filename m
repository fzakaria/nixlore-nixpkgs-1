From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: 0.20.0 -> 0.21.0
Date: Tue, 24 Oct 2023 08:17:06 +0000
Message-ID: <262591.rc1369785551@nixpkgs.nixlore.dev>
In-Reply-To: <262591.rc1369782198@nixpkgs.nixlore.dev>
References: <262591@nixpkgs.nixlore.dev> <262591.rc1369782198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262591#discussion_r1369785551
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
> @@ -109,13 +102,25 @@ stdenv.mkDerivation rec {
> [...]
>      amf-headers
> +    intel-media-sdk
>      svt-av1
>      libappindicator
> +    libnotify
>    ] ++ lib.optionals cudaSupport [
>      cudaPackages.cudatoolkit
>    ];

According to https://github.com/LizardByte/Sunshine/blob/3212b036a1822c7225673c7c1eb742998700a03f/docker/fedora-37.dockerfile#L63-L65, intel-media-sdk shoud only be required on x86_64 platform.
