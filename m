From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] movim: include authentication patch & remove parallel dependency
Date: Sat, 27 Apr 2024 09:50:30 +0000
Message-ID: <307130.rc1581781975@nixpkgs.nixlore.dev>
In-Reply-To: <307130.rc1581775195@nixpkgs.nixlore.dev>
References: <307130@nixpkgs.nixlore.dev> <307130.rc1581775195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307130#discussion_r1581781975
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -103,22 +103,20 @@ let
> [...]
> -              find ${appDir}/public -type f ${findTextFileNames} \
> -                | ${lib.getExe pkgs.parallel} ${lib.escapeShellArgs [
> -                    "--will-cite"
> -                    "-j $NIX_BUILD_CORES"
> -                    "${lib.getExe gzip.package} -c -${builtins.toString gzip.compressionLevel} {} > {}.gz"
> -                   ]}
> +              find ${appDir}/public -type f ${findTextFileNames} -print0 \
> +                | xargs -0 -n 1 -P $NIX_BUILD_CORES ${writeShellScript "movim_precompress_broti" ''

Good catch. I didn’t run the test command yet but should
