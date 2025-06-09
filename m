From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: 0-unstable-2025-05-16 -> 0-unstable-2025-06-03
Date: Mon, 09 Jun 2025 10:53:38 +0000
Message-ID: <414586.rc2135508449@nixpkgs.nixlore.dev>
In-Reply-To: <414586.rc2134542817@nixpkgs.nixlore.dev>
References: <414586@nixpkgs.nixlore.dev> <414586.rc2134542817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414586#discussion_r2135508449
X-GitHub-Login: schonfinkel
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

@wolfgangwalther now the version is properly updated, but the hash is not:

```
++ nix-instantiate --eval -E 'with import ./. {}; postgresqlPackages.omnigres.src.gitRepoUrl'
++ tr -d '"'
+ url=https://github.com/omnigres/omnigres.git
++ mktemp -d
+ tmpdir=/tmp/nix-shell-6588-0/tmp.xxskSgGvFQ
+ cloneArgs=()
+ [[ 1 == \1 ]]
+ cloneArgs+=(--depth=1)
+ [[ -n master ]]
+ cloneArgs+=(--branch="$branch")
+ git clone --depth=1 --branch=master https://github.com/omnigres/omnigres.git /tmp/nix-shell-6588-0/tmp.xxskSgGvFQ
Cloning into '/tmp/nix-shell-6588-0/tmp.xxskSgGvFQ'...
+ pushd /tmp/nix-shell-6588-0/tmp.xxskSgGvFQ
++ git show -s --pretty=format:%cs
+ commit_date=2025-06-03
++ git show -s --pretty=format:%H
+ commit_sha=d347be5ae1d79645ac277d19080eacba7b229cf8
+ last_tag=
+ [[ -z 1 ]]
+ last_tag=0
+ [[ ! 0 =~ ^[[:digit:]] ]]
+ new_version=0-unstable-2025-06-03
+ popd
+ update-source-version postgresqlPackages.omnigres 0-unstable-2025-06-03 --rev=d347be5ae1d79645ac277d19080eacba7b229cf8
update-source-version: error: Failed to replace source hash of 'postgresqlPackages.omnigres' to a temporary hash!


--- SHOWING ERROR LOG FOR omnigres-0-unstable-2025-05-16 ----------------------
The update script for omnigres-0-unstable-2025-05-16 failed with exit code 1
```

still investigating
