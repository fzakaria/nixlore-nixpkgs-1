From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-find-repos: init at 2.1.0
Date: Fri, 10 May 2024 14:12:46 +0000
Message-ID: <310098.rc1596807932@nixpkgs.nixlore.dev>
In-Reply-To: <310098.patch.ae29391886a6@nixpkgs.nixlore.dev>
References: <310098@nixpkgs.nixlore.dev> <310098.patch.ae29391886a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310098#discussion_r1596807932
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-find-repos/default.nix b/pkgs/development/python-modules/git-find-repos/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  build-system = [setuptools-scm];
> +
> +  meta = with lib; {
> +    description = "A simple CLI tool for finding git repositories.";
> +    homepage = "https://github.com/acroz/git-find-repos";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [yajo];
> +  };

```suggestion
  meta = {
    description = "A simple CLI tool for finding git repositories.";
    homepage = "https://github.com/acroz/git-find-repos";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ yajo ];
  };
```

The use of `with lib;` is discouraged. ref: https://github.com/NixOS/nixpkgs/pull/293767
You can put `lib.licenses.mit` in `meta.license`, and others too.
