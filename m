From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Sun, 17 Mar 2024 00:24:37 +0000
Message-ID: <296461.rc1527376245@nixpkgs.nixlore.dev>
In-Reply-To: <296461.patch.9032d723d020@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.patch.9032d723d020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1527376245
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmamba/package.nix b/pkgs/by-name/li/libmamba/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +, ...
> +}:
> +let
> +  mamba-libsolv = libsolv.override { withConda = true; };
> +in
> +stdenv.mkDerivation rec {
> +  nativeBuildInputs = [ cmake python3 ];
> +  propagatedBuildInputs = [ fmt spdlog tl-expected nlohmann_json yaml-cpp simdjson reproc mamba-libsolv curl libarchive zstd bzip2 ];

I'd rather have the list expanded. Overall, I think using `nixfmt-rfc-style` is probably not a bad idea regardless of one's preferences
