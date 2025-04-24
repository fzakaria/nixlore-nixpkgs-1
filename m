From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zenmap: init at 7.95
Date: Thu, 24 Apr 2025 22:08:16 +0000
Message-ID: <393262.rc2059308693@nixpkgs.nixlore.dev>
In-Reply-To: <393262.rc2013330510@nixpkgs.nixlore.dev>
References: <393262@nixpkgs.nixlore.dev> <393262.rc2013330510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393262#discussion_r2059308693
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenmap/package.nix b/pkgs/by-name/ze/zenmap/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  build-system = with python3Packages; [
> +    setuptools
> +  ];
> +
> +  nativeBuildInputs = [
> +    wrapGAppsHook3
> +    gobject-introspection
> +  ];

If it's a library we link against and need at runtime (not only build-time) it should go into `buildInputs`.
