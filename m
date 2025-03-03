From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steel: init at 0.6.0-unstable-2025-02-27
Date: Mon, 03 Mar 2025 17:16:45 +0000
Message-ID: <380503.rc1977889648@nixpkgs.nixlore.dev>
In-Reply-To: <380503.patch.2b93bb147cef@nixpkgs.nixlore.dev>
References: <380503@nixpkgs.nixlore.dev> <380503.patch.2b93bb147cef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380503#discussion_r1977889648
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "mattwparas";
> +    repo = "steel";
> +    rev = "f1a605a0f3fe321f4605a80c4497eda2eac5ffce";
> +    hash = "sha256-3Iqoy2J9wY3T5jOSjtEk1aT+Q3ncNmmpQ/LY/iyvKuY=";
> +  };
> +

```suggestion

  # error: linker `aarch64-linux-gnu-gcc` not found
  postPatch = ''
    rm .cargo/config
  '';

```
This will fix the build on `aarch64-linux`.
