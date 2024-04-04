From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: add extensionCheck helper
Date: Thu, 04 Apr 2024 06:16:26 +0000
Message-ID: <299756.rc1550988472@nixpkgs.nixlore.dev>
In-Reply-To: <299756.patch.bfcb3bf6f942@nixpkgs.nixlore.dev>
References: <299756@nixpkgs.nixlore.dev> <299756.patch.bfcb3bf6f942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299756#discussion_r1550988472
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgjwt.nix b/pkgs/servers/sql/postgresql/ext/pgjwt.nix
> @@ -19,6 +19,15 @@ stdenv.mkDerivation {
>  
>    passthru.updateScript = unstableGitUpdater { };
>  
> +  passthru.tests.extension = extensionCheck {
> +    postgresqlPackage = postgresql.withPackages (_: [ finalAttrs.finalPackage ]);

Do you see a specific reason why we need to pass the `postgresql` package instead of just the the `withPackages` function argument? I don't think we should ever mess with `postgresql` (i.e. overrides or so) here.

So maybe just:

 ```suggestion
    packages = _: [ finalAttrs.finalPackage ];
```

And then pass this to `this.withPackages ...` in `generic.nix`.
