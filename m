From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pdftms: init at 0-unstable-2025-02-14
Date: Sat, 15 Mar 2025 09:55:05 +0000
Message-ID: <382059.rc1996705581@nixpkgs.nixlore.dev>
In-Reply-To: <382059.patch.40b37bb42422@nixpkgs.nixlore.dev>
References: <382059@nixpkgs.nixlore.dev> <382059.patch.40b37bb42422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382059#discussion_r1996705581
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdftms/package.nix b/pkgs/by-name/pd/pdftms/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  buildInputs = [
> +    gnumake
> +    gcc
> +    yaml-cpp
> +  ];
> +
> +  # Use -B -S to avoid error with normal mkdir -p build etc
> +  configurePhase = ''

Please include `runHook preConfigure` and `runHook postConfigure`. Similar for the build and install phases.
