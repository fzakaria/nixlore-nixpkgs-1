From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jumpy: use fetchCargoVendor
Date: Wed, 05 Mar 2025 23:13:33 +0000
Message-ID: <387431.rc1982317918@nixpkgs.nixlore.dev>
In-Reply-To: <387431.rc1982296664@nixpkgs.nixlore.dev>
References: <387431@nixpkgs.nixlore.dev> <387431.rc1982296664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387431#discussion_r1982317918
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jumpy/package.nix b/pkgs/by-name/ju/jumpy/package.nix
> @@ -26,13 +26,9 @@ rustPlatform.buildRustPackage rec {
> [...]
> -      "bevy_egui-0.21.0" = "sha256-hu55tZQppw1NajwqIsYsw6de0IAwQwgra3D9OFzSSLc=";
> -      "bones_asset-0.3.0" = "sha256-1UeOXW6O/gMQBBUnHxRreJgmiUTPC5SJB+uLn9V8aa4=";
> -      "kira-0.8.5" = "sha256-z4R5aIaoRQQprL6JsVrFI69rwTOsW5OH01+jORS+hBQ=";
> -    };
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit pname version src;
> +    hash = "sha256-hVEpTNTXwOQoxlhOewUvHyfBh+APnx8Fox90CmdMRQ4=";
>    };

It is pretty recent, it will probably be the default for `buildRustPackage` soon
https://github.com/NixOS/nixpkgs/blob/cf659838604b4809dbfbfa3519013eaefe3609fa/doc/release-notes/rl-2505.section.md?plain=1#L18-L20
