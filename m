From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NDI6 SDK + DistroAV obs-studio plugin
Date: Sun, 29 Dec 2024 12:50:30 +0000
Message-ID: <368924.rc1899125549@nixpkgs.nixlore.dev>
In-Reply-To: <368924.patch.92c9f252eb49@nixpkgs.nixlore.dev>
References: <368924@nixpkgs.nixlore.dev> <368924.patch.92c9f252eb49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368924#discussion_r1899125549
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nd/ndi-6/package.nix b/pkgs/by-name/nd/ndi-6/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    if stdenv.hostPlatform.isAarch64 then
> +      "aarch64-rpi4-linux-gnueabi"
> +    else if stdenv.hostPlatform.isAarch32 then
> +      "arm-rpi2-linux-gnueabihf"
> +    else if stdenv.hostPlatform.isx86_64 then
> +      "x86_64-linux-gnu"
> +    else if stdenv.hostPlatform.isi686 then
> +      "i686-linux-gnu"

FYI: Nixpkgs no longer supports 32-bit x86. It's alright to keep it here, but you aren't expected to maintain it if it ever breaks.
