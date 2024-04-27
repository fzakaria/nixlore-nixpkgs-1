From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] movim: include authentication patch & remove parallel dependency
Date: Sat, 27 Apr 2024 05:52:53 +0000
Message-ID: <307130.rc1581738367@nixpkgs.nixlore.dev>
In-Reply-To: <307130.patch.13852fc9ad82@nixpkgs.nixlore.dev>
References: <307130@nixpkgs.nixlore.dev> <307130.patch.13852fc9ad82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307130#discussion_r1581738367
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -102,23 +102,27 @@ let
> [...]
> -              find ${appDir}/public -type f ${findTextFileNames} \
> -                | ${lib.getExe pkgs.parallel} ${lib.escapeShellArgs [
> -                    "--will-cite"
> -                    "-j $NIX_BUILD_CORES"
> -                    "${lib.getExe gzip.package} -c -${builtins.toString gzip.compressionLevel} {} > {}.gz"
> -                   ]}
> +              find ${appDir}/public -type f ${findTextFileNames} | while read -r file; do
> +                precompress_gzip $file &

How many files do we have? This doesn't set any upper bound on how many processes are spawned. I am bit concerned about error handling here as well, since nothing in this loops track for failed processes.
