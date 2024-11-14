From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.sqlite_fdw: init at 2.4.0
Date: Thu, 14 Nov 2024 18:45:14 +0000
Message-ID: <350353.rc1842734312@nixpkgs.nixlore.dev>
In-Reply-To: <350353.rc1835772720@nixpkgs.nixlore.dev>
References: <350353@nixpkgs.nixlore.dev> <350353.rc1835772720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350353#discussion_r1842734312
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix b/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/lib $out/share/postgresql/extension
> +    mv *.so *.dylib $out/lib
> +    mv *.sql *.control $out/share/postgresql/extension
> +    runHook postInstall
> +  '';

@apfelkuchen6 #344039 has now reached master. Could you rebase this PR and take advance of the much easier `installPhase` via `buildPostgresqlExtension`?
