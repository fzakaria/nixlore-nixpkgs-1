From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fastmri: init at 0.3.0
Date: Sun, 19 Jan 2025 03:13:36 +0000
Message-ID: <372506.rc1921407331@nixpkgs.nixlore.dev>
In-Reply-To: <372506.patch.8664bcb5f6d5@nixpkgs.nixlore.dev>
References: <372506@nixpkgs.nixlore.dev> <372506.patch.8664bcb5f6d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372506#discussion_r1921407331
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmri/default.nix b/pkgs/development/python-modules/fastmri/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  # banding_removal folder also has a subfolder named "fastmri"
> +  # and np.product is substituted with np.prod in new numpy versions
> +  postPatch = ''
> +    substituteInPlace tests/test_math.py \
> +      --replace-fail "np.product" "np.prod"
> +    substituteInPlace tests/conftest.py \
> +      --replace-fail "np.product" "np.prod"

not a blocker

How about submitting the patch to the upstream?
