From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/victoriametrics: Add ability to pass basicAuthPassword file
Date: Mon, 06 Jan 2025 14:03:03 +0000
Message-ID: <370996.rc1904189690@nixpkgs.nixlore.dev>
In-Reply-To: <370996.patch.7618a36ab389@nixpkgs.nixlore.dev>
References: <370996@nixpkgs.nixlore.dev> <370996.patch.7618a36ab389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370996#discussion_r1904189690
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

As according VMs `--help` (if I read it correctly ) `httpAuth.username` of null disables basic auth, we might want to add an assertion, that if `basicAuthPasswordFile` is set we require a username to be set (hope it's understandable what I mean)
