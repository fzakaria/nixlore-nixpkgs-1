From: "Sudokamikaze" <Sudokamikaze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/victoriametrics: Add ability to pass basicAuthPassword file
Date: Mon, 06 Jan 2025 18:12:14 +0000
Message-ID: <370996.rc1904478961@nixpkgs.nixlore.dev>
In-Reply-To: <370996.rc1904189690@nixpkgs.nixlore.dev>
References: <370996@nixpkgs.nixlore.dev> <370996.rc1904189690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370996#discussion_r1904478961
X-GitHub-Login: Sudokamikaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victoriametrics.nix b/nixos/modules/services/databases/victoriametrics.nix
> @@ -140,9 +154,17 @@ in
>          ExecStart = lib.escapeShellArgs (
>            startCLIList
>            ++ lib.optionals (cfg.prometheusConfig != { }) [ "-promscrape.config=${prometheusConfigYml}" ]
> +          ++ lib.optional (cfg.basicAuthUsername != null) "-httpAuth.username=${cfg.basicAuthUsername}"

Added change to assetions we discussed in [75ef91d](https://github.com/NixOS/nixpkgs/commit/75ef91d3258a8ec919893745b2679f061217689c)
