From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ksoloti: init at 1.0.12-8
Date: Thu, 13 Jun 2024 18:31:09 +0000
Message-ID: <319591.rc1638713391@nixpkgs.nixlore.dev>
In-Reply-To: <319591.patch.ea615cc6ccb3@nixpkgs.nixlore.dev>
References: <319591@nixpkgs.nixlore.dev> <319591.patch.ea615cc6ccb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319591#discussion_r1638713391
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ksoloti/package.nix b/pkgs/by-name/ks/ksoloti/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +    '';
> +  };
> +
> +  ksoloti-runtime = stdenv.mkDerivation {
> +    name = "ksoloti-runtime";
> +    inherit src;
> +    buildInputs = [ chibios ];
> +    nativeBuildInputs = [ patched-dfu-util gcc-arm-embedded-6 ];

So just to be absolutely clear, there is never a situation where anyone would want to compile this runtime to run on anything else than 32-bit arm? aarch64? This is strictly firmware for the Ksoloti Core device?
