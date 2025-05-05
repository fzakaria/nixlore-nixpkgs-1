From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Mon, 05 May 2025 13:00:43 +0000
Message-ID: <403862.rc2073402988@nixpkgs.nixlore.dev>
In-Reply-To: <403862.patch.2c503c36992b@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev> <403862.patch.2c503c36992b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#discussion_r2073402988
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sobjectizer/package.nix b/pkgs/by-name/so/sobjectizer/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "Stiffstream";
> +    repo = "sobjectizer";
> +    tag = "v.${finalAttrs.version}";
> +    hash = "sha256-tIqWgd6TppHfqZk3XHzhG0t+Nn8BQCTP81UD7ls67UE=";
> +  };
> +

So it turns out that the upstream repository made a mistake when writing their build system files.
By using the `fetchpatch` function and the patch URL https://github.com/Stiffstream/sobjectizer/commit/8903cb6ab0547e8914506105dd97e6564aea9fc1.patch, you can apply this pull request's diff via the `patches` field (this should go directly after `src`). If this is unclear, I recommend using Ctrl+F to see usages of `fetchpatch` throughout the nixpkgs tree.
