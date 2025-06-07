From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: 0-unstable-2025-05-16 -> 0-unstable-2025-06-03
Date: Sat, 07 Jun 2025 10:27:02 +0000
Message-ID: <414586.rc2133720625@nixpkgs.nixlore.dev>
In-Reply-To: <414586.patch.d6b530cc9c1b@nixpkgs.nixlore.dev>
References: <414586@nixpkgs.nixlore.dev> <414586.patch.d6b530cc9c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414586#discussion_r2133720625
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -75,6 +78,19 @@ postgresqlBuildExtension (finalAttrs: {
> [...]
> +      export PATH="${
> +        lib.makeBinPath [
> +          git
> +        ]
> +      }:$PATH"
> +      suffix=$(git show -s --date=format:'%Y-%m-%d' --format=%cd)
> +      echo "0-unstable-$suffix"
> +    '';

```suggestion
    tagConverter = writeShellScript "tag-converter.sh" ''
      suffix=$(${lib.getExe git} show -s --date=format:'%Y-%m-%d' --format=%cd)
      echo "0-unstable-$suffix"
    '';
```
