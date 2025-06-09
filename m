From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: 0-unstable-2025-05-16 -> 0-unstable-2025-06-03
Date: Mon, 09 Jun 2025 12:15:12 +0000
Message-ID: <414586.rc2135611589@nixpkgs.nixlore.dev>
In-Reply-To: <414586.patch.d6b530cc9c1b@nixpkgs.nixlore.dev>
References: <414586@nixpkgs.nixlore.dev> <414586.patch.d6b530cc9c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414586#discussion_r2135611589
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -75,6 +79,19 @@ postgresqlBuildExtension (finalAttrs: {
> [...]
> +    tagConverter = writeShellScript "tag-converter.sh" ''
> +      REPO="omnigres/omnigres"
> +      URL="https://api.github.com/repos/$REPO/commits/master"
> +      read -r input_tag
> +      commit_date=${lib.getExe curl} -s $URL | ${lib.getExe jq} -r '.commit.committer.date' | xargs -I{} date -u -d {} +%Y-%m-%d
> +      printf '%s' $commit_date
> +    '';
> +  };

```suggestion
  passthru.updateScript = unstableGitUpdater {
    hardcodeZeroVersion = true;
  };
```

This seems to work for me.
