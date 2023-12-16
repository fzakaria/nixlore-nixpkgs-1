From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 03:33:25 +0000
Message-ID: <272380.rc1428665478@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r1785114769@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r1785114769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428665478
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,154 @@
> [...]
> +}:
> +
> +let
> +  keep = [ "MITM_CACHE_PORT" "MITM_CACHE_KEYSTORE" "MITM_CACHE_KS_PWD" "MITM_CACHE_CA" ];
> +  availablePackages' = map (drv: ''(builtins.storePath "${drv}")'') availablePackages;
> +  gradleScript = writeScript "gradle-commands.sh" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell --pure ${lib.concatMapStringsSep " " (x: "--keep ${x}") keep} -i bash -p coreutils ${lib.concatStringsSep " " availablePackages'}

Could this script pin `bash`, `coreutils`, etc to make sure it behaves consistently across platforms. `nix-shell` may also not be available on some machines.
