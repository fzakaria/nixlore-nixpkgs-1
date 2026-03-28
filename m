From: "Reputable2772" <Reputable2772@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaiasky: init at 3.7.1
Date: Sat, 28 Mar 2026 15:02:48 +0000
Message-ID: <390356.rc3004925736@nixpkgs.nixlore.dev>
In-Reply-To: <390356.rc3004822985@nixpkgs.nixlore.dev>
References: <390356@nixpkgs.nixlore.dev> <390356.rc3004822985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390356#discussion_r3004925736
X-GitHub-Login: Reputable2772
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaiasky/package.nix b/pkgs/by-name/ga/gaiasky/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    jdk25
> +    libGL
> +  ];
> +
> +  gradleBuildTask = "core:dist";
> +
> +  # Gaiasky binary has to be executed to generate manpage.
> +  # However, since since /usr/bin/env bash is hardcoded in the binary

I tried using `patchShebangs` and then generating the documentation (using `generateManPage`), but it overwrites the patched files. I'll manually generate it in the postBuild phase instead.
