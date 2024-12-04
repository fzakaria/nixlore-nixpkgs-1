From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qhexedit2: init at 0.8.9
Date: Wed, 04 Dec 2024 20:05:24 +0000
Message-ID: <343340.rc1870212243@nixpkgs.nixlore.dev>
In-Reply-To: <343340.patch.07e0e431b1d3@nixpkgs.nixlore.dev>
References: <343340@nixpkgs.nixlore.dev> <343340.patch.07e0e431b1d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343340#discussion_r1870212243
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qh/qhexedit2/package.nix b/pkgs/by-name/qh/qhexedit2/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  };
> +
> +  patches = [
> +    # Adds support for the version flag
> +    (fetchpatch {
> +      url = "https://github.com/Simsys/qhexedit2/commit/85a6732fe1e8b829b2b34519909514a62ad91099.patch";
> +      hash = "sha256-m8OBcuKiFoiAR7/f/JxCfiY8v2KwLogHfbqHSO5QPyw=";
> +    })

This commit is part of your PR and not on the master branch. Thus it might just disappear in the future. In general, it's not a good idea to have such a potentially unstable URL in here - somebody checking out this commit in a year from now, might just be faced with a 404 here.

So either we wait until that's committed, or we move the patch into the repo. But given the size of the patch, I'd say we should not move it in here - we're not qualified to review this, this should be reviewed upstream.

It seems this patch is not needed to make it build, so I suggest to leave it out for now.
