From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/victoriametrics: Add ability to pass basicAuthPassword file
Date: Mon, 06 Jan 2025 15:45:31 +0000
Message-ID: <370996.rc1904314446@nixpkgs.nixlore.dev>
In-Reply-To: <370996.rc1904189690@nixpkgs.nixlore.dev>
References: <370996@nixpkgs.nixlore.dev> <370996.rc1904189690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370996#discussion_r1904314446
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victoriametrics.nix b/nixos/modules/services/databases/victoriametrics.nix
> @@ -140,9 +154,17 @@ in
>          ExecStart = lib.escapeShellArgs (
>            startCLIList
>            ++ lib.optionals (cfg.prometheusConfig != { }) [ "-promscrape.config=${prometheusConfigYml}" ]
> +          ++ lib.optional (cfg.basicAuthUsername != null) "-httpAuth.username=${cfg.basicAuthUsername}"

on my opinion you can add that assertion also to this pr, but thats up to you. 
vmagent and victoriametrics go together kinda anyways.
But prefer which works better for you :)
