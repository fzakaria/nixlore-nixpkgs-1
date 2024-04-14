From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainbowcrack: init at 1.8
Date: Sun, 14 Apr 2024 12:02:14 +0000
Message-ID: <288895.rc1564655212@nixpkgs.nixlore.dev>
In-Reply-To: <288895.rc1564652350@nixpkgs.nixlore.dev>
References: <288895@nixpkgs.nixlore.dev> <288895.rc1564652350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288895#discussion_r1564655212
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "1.8";
> +
> +  src = fetchurl {
> +    url = "http://project-rainbowcrack.com/rainbowcrack-${version}-linux64.zip";
> +    hash = "sha256-xMC9teHiDvBY/VHV63TsNQjdcuLqHGeXUyjHvRTO9HQ=";
> +  };
> +
> +  buildInputs = [ alglib unzip ];

`buildInputs` will not work in this case. There's no linker command in this derivation. You may need `autoPatchelfHook` with `runtimeDependencies`.
