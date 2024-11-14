From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] saber: init at 0.25.2
Date: Thu, 14 Nov 2024 08:49:57 +0000
Message-ID: <354119.rc1841797552@nixpkgs.nixlore.dev>
In-Reply-To: <354119.patch.1b169c7edf40@nixpkgs.nixlore.dev>
References: <354119@nixpkgs.nixlore.dev> <354119.patch.1b169c7edf40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354119#discussion_r1841797552
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfium-binaries/package.nix b/pkgs/by-name/pd/pdfium-binaries/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  stdenv,
> +}:
> +let
> +  version = "6721";
> +  src =
> +    let
> +      inherit (stdenv.hostPlatform) system;
> +      selectSystem = attrs: attrs.${system} or (throw "Unsupported system: ${system}");

This is not necessary as attempting to build a derivation on an unsupported platform already fails anyway.
