From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] movim: include authentication patch & remove parallel dependency
Date: Sat, 27 Apr 2024 05:51:29 +0000
Message-ID: <307130.rc1581738180@nixpkgs.nixlore.dev>
In-Reply-To: <307130.patch.13852fc9ad82@nixpkgs.nixlore.dev>
References: <307130@nixpkgs.nixlore.dev> <307130.patch.13852fc9ad82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307130#discussion_r1581738180
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -102,23 +102,27 @@ let
> [...]
> +              precompress_gzip() {
> +                file="$1"
> +                ${lib.getExe gzip.package} -c -${builtins.toString gzip.compressionLevel} $file > $file.gz
> +              }
> +
>                echo -n "Precompressing static files with Gzip …"
> -              find ${appDir}/public -type f ${findTextFileNames} \
> -                | ${lib.getExe pkgs.parallel} ${lib.escapeShellArgs [

Btw. xargs also has a -P flag for parallel execution if this makes a difference. Also xargs without parallel execution might be a replacement. Can you go more into detail what the issue with $PATH is?
