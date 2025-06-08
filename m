From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: 0-unstable-2025-05-16 -> 0-unstable-2025-06-03
Date: Sun, 08 Jun 2025 08:45:31 +0000
Message-ID: <414586.rc2134542817@nixpkgs.nixlore.dev>
In-Reply-To: <414586.patch.d6b530cc9c1b@nixpkgs.nixlore.dev>
References: <414586@nixpkgs.nixlore.dev> <414586.patch.d6b530cc9c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414586#discussion_r2134542817
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -75,6 +78,14 @@ postgresqlBuildExtension (finalAttrs: {
> [...]
>  
> +  passthru.updateScript = unstableGitUpdater {
> +    branch = "master";
> +    tagConverter = writeShellScript "tag-converter.sh" ''
> +      suffix=$(${lib.getExe git} show -s --date=format:'%Y-%m-%d' --format=%cd)
> +      echo "0-unstable-$suffix"
> +    '';
> +  };

I tried the update script, but it sets the version as this:

```
  version = "0-unstable-2025-06-03-unstable-2025-06-03";
```

Did you try the update script before? You can do so with `nix-shell maintainers/scripts/update.nix --argstr package postgresqlPackages.omnigres`.

For this purpose it would also be much better to split this into two commits: First commit adds the update script, second commit does the update. Then you can just drop the second commit and recreate it with the update script to test.
