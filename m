From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isle-portable: init at 0-unstable-2025-06-23
Date: Fri, 27 Jun 2025 21:54:01 +0000
Message-ID: <419421.rc2172915767@nixpkgs.nixlore.dev>
In-Reply-To: <419421.patch.9d712bafa187@nixpkgs.nixlore.dev>
References: <419421@nixpkgs.nixlore.dev> <419421.patch.9d712bafa187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419421#discussion_r2172915767
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +      mesa
> +      alsa-lib
> +    ];
> +
> +  cmakeFlags = [
> +    (lib.strings.cmakeBool "DOWNLOAD_DEPENDENCIES" false)
> +    (lib.strings.cmakeBool "ISLE_DEBUG" imguiDebug)
> +    (lib.strings.cmakeFeature "ISLE_EMSCRIPTEN_HOST" emscriptenHost)

Nit: those lib functions don't require `.strings`. They are available under toplevel `lib` too
