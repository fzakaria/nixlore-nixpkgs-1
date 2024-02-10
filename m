From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Sat, 10 Feb 2024 13:50:17 +0000
Message-ID: <278454.rc1485116689@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1485116689
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +  pyproject = true;
> +
> +  patches = [
> +    # See https://github.com/mealie-recipes/mealie/pull/3102
> +    # Replace hardcoded paths in code with environment variables (meant for inside Docker only)
> +    # So we can configure easily where the data is stored on the server
> +    ./mealie_model_path.patch
> +    ./mealie_init_db.patch

Now that you've upstreamed the patches: it's idiomatic to use `fetchpatch` to download the patches, rather than vendor them.

So something like:

```suggestion
    # https://github.com/mealie-recipes/mealie/pull/3102
    # Replace hardcoded paths in code with environment variables (meant for inside Docker only)
    # So we can configure easily where the data is stored on the server
    (fetchpatch {
      name = "mealie-model-path.patch";
      url = "https://github.com/mealie-recipes/mealie/commit/e445705c5d26b895d806b96b2f330d4e9aac3723.patch";
      hash = ""; # FIXME
    })
    (fetchpatch {
      name = "mealie-init-db.patch";
      url = "https://github.com/mealie-recipes/mealie/commit/06c528bfac0708af66aa0629f2e2232ddf07768f.patch";
      hash = ""; # FIXME
    })
```

And delete those two files.
