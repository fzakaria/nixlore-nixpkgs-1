From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hydra: fix hydra-compress-logs choking up on quoting when using zstd
Date: Mon, 16 Dec 2024 07:46:02 +0000
Message-ID: <363980.rc1886319290@nixpkgs.nixlore.dev>
In-Reply-To: <363980.patch.eb46f107af50@nixpkgs.nixlore.dev>
References: <363980@nixpkgs.nixlore.dev> <363980.patch.eb46f107af50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363980#discussion_r1886319290
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
> @@ -515,12 +515,13 @@ in
>            ''
>              set -eou pipefail
>              compression=$(sed -nr 's/compress_build_logs_compression = ()/\1/p' ${baseDir}/hydra.conf)
> +            compressionCmd=()

I think this would break the case where `$compression` is neither empty nor "zstd" to begin with. Is that possible?

If yes, then the result of the sed should seed the array initially.
