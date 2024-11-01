From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminusdb: init at 12.0.2
Date: Fri, 01 Nov 2024 15:15:10 +0000
Message-ID: <303209.rc1825940860@nixpkgs.nixlore.dev>
In-Reply-To: <303209.patch.d06e443656b9@nixpkgs.nixlore.dev>
References: <303209@nixpkgs.nixlore.dev> <303209.patch.d06e443656b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303209#discussion_r1825940860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminusdb/package.nix b/pkgs/by-name/te/terminusdb/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    repo = "terminusdb";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-5Wa0Z453+y3wbLNWKbd/9n0Dczgv4uXZGbgd/LHKe90=";
> +    leaveDotGit = true;
> +    postFetch = ''
> +      # Will be used for `TERMINUSDB_GIT_HASH`
> +      git -C $out rev-parse HEAD > $out/COMMIT
> +      find "$out" -name .git -type d -exec rm -rf {} +

```suggestion
      rm -rf .git
```
