From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop-source: build ringrtc & webrtc from source
Date: Wed, 09 Apr 2025 06:57:13 +0000
Message-ID: <397112.rc2034606774@nixpkgs.nixlore.dev>
In-Reply-To: <397112.patch.b7a194413f76@nixpkgs.nixlore.dev>
References: <397112@nixpkgs.nixlore.dev> <397112.patch.b7a194413f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397112#discussion_r2034606774
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop-source/package.nix b/pkgs/by-name/si/signal-desktop-source/package.nix
> @@ -145,12 +146,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      {
> +        # https://nodejs.org/api/os.html#osarch
> +        "x86_64" = "x64";
> +        "aarch64" = "arm64";
> +      }
> +      .${stdenv.hostPlatform.parsed.cpu.name}
> +        or (throw "unsupported platform ${stdenv.hostPlatform.parsed.cpu.name}")
> +    }.node

Surely this logic would look better in a `let in` block...

Or maybe use `*` instead of being explicit with the dirs?
