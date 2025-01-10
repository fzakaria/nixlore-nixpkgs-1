From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: fix build if pythonSupport is enabled
Date: Fri, 10 Jan 2025 19:13:14 +0000
Message-ID: <372655.rc1911024950@nixpkgs.nixlore.dev>
In-Reply-To: <372655.patch.b6773ad79eb3@nixpkgs.nixlore.dev>
References: <372655@nixpkgs.nixlore.dev> <372655.patch.b6773ad79eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372655#discussion_r1911024950
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -378,10 +380,19 @@ let
> [...]
> +      postFixup =
> +        lib.optionalString stdenv'.hostPlatform.isGnu ''
> +          # initdb needs access to "locale" command from glibc.
> +          wrapProgram $out/bin/initdb --prefix PATH ":" ${glibc.bin}/bin
> +        ''
> +        + lib.optionalString pythonSupport (
> +          let
> +            pythonPath = "${python3}/lib/python${python3.sourceVersion.major}.${python3.sourceVersion.minor}/site-packages";

I think there is something like this, not exactly sure, though.

```suggestion
            pythonPath = "${python3}/${python3.sitePackages}";
```
