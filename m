From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bevy_skein: init at 0.1.4
Date: Wed, 23 Apr 2025 08:39:36 +0000
Message-ID: <396769.rc2055549086@nixpkgs.nixlore.dev>
In-Reply-To: <396769.rc2055547415@nixpkgs.nixlore.dev>
References: <396769@nixpkgs.nixlore.dev> <396769.rc2055547415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396769#discussion_r2055549086
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bevy_skein/package.nix b/pkgs/by-name/be/bevy_skein/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-Q/6s4nLKrIfbJ+rJCsEiT5XnEp3mAS9K74L0iR4LYdU=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs =
> +    [ openssl ]
> +    ++ lib.optionals stdenv.isLinux [

For explanation: this is relevant for cross compiling, where `stdenv.hostPlatform` is the platform we are building **for**, and `stdenv.buildPlatform` is the platform we are building **on**
