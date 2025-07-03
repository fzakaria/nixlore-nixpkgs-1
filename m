From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Thu, 03 Jul 2025 09:50:54 +0000
Message-ID: <406725.rc2182360697@nixpkgs.nixlore.dev>
In-Reply-To: <406725.r2982518166@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.r2982518166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2182360697
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,200 @@
> [...]
> +  procps,
> +  systemdMinimal,
> +  wireguard-tools,
> +}:
> +let
> +  patchedPkgs =
> +    let
> +      baseURL = "https://github.com/Tunnelblick/Tunnelblick/raw/master/third_party/sources/openvpn";

This is not going to work, we cannot rely on patches pulled from a non pinned location, we need something stable otherwise the FOD of the patches are likely going to be broken at some point.
