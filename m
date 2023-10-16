From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cowsql: 0.15.2 -> 1.15.3
Date: Mon, 16 Oct 2023 12:24:02 +0000
Message-ID: <261387.rc1360575967@nixpkgs.nixlore.dev>
In-Reply-To: <261387.patch.1097302bf2af@nixpkgs.nixlore.dev>
References: <261387@nixpkgs.nixlore.dev> <261387.patch.1097302bf2af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261387#discussion_r1360575967
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cowsql/package.nix b/pkgs/by-name/co/cowsql/package.nix
> @@ -10,14 +10,15 @@
> [...]
> +  version = "1.15.3";
>  
>    src = fetchFromGitHub {
>      owner = "cowsql";
>      repo = "cowsql";
> -    rev = "refs/tags/v${version}";
> +    # this project seems to delete tags, use commit ref instead
> +    rev = "a1d49d0d3e40b32ba655fffe14b7669c2aa1bcec"; # refs/tags/v1.15.3

```suggestion
    rev = "refs/tags/v${version}";
```

Please leave the tag rev. This is a relatively new project and it seems they decided to change their versioning scheme.
