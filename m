From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-ce: Restore version check on Linux with a workaround
Date: Mon, 10 Feb 2025 07:29:44 +0000
Message-ID: <380827.rc1948515911@nixpkgs.nixlore.dev>
In-Reply-To: <380827.patch.57482bbea6b3@nixpkgs.nixlore.dev>
References: <380827@nixpkgs.nixlore.dev> <380827.patch.57482bbea6b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380827#discussion_r1948515911
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mongodb-ce/package.nix b/pkgs/by-name/mo/mongodb-ce/package.nix
> @@ -66,11 +66,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    # requires access to `/sys/devices/system/cpu/possible`.
>    # See https://github.com/NixOS/nixpkgs/issues/377016
> -  doInstallCheck = stdenv.hostPlatform.isDarwin;
> +
> +  # This workaround allows us to run the version check on Linux 
> +  # with MongoDB 8+ and the new tcmalloc. This will be set as an
> +  # environment variable at build time.
> +  MALLOC_CONF = "percpu_arena:disabled";

I think it should be env.MALLOC_CONF
