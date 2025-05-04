From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sun, 04 May 2025 18:40:13 +0000
Message-ID: <404027.rc2072681276@nixpkgs.nixlore.dev>
In-Reply-To: <404027.rc2072583183@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.rc2072583183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2072681276
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,87 @@
> [...]
> +     "-DPython3_EXECUTABLE=${python3}/bin/python3"
> +     "-DPython_EXECUTABLE=${python3}/bin/python3"
> +  ];
> +
> +  buildPhase = ''
> +    cmake -S . -B build
> +    cmake --build build --parallel
> +  '';

Ah, I see. We should try to turn that into a regular buildPhase and setting various options (target, parallel building etc.). But I am no cmake wizard either, so can't immediately tell you how ;)
