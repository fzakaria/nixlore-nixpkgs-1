From: "ezrizhu" <ezrizhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: 3.80.1 -> 4.16.0
Date: Wed, 21 May 2025 19:00:16 +0000
Message-ID: <377334.rc2100969856@nixpkgs.nixlore.dev>
In-Reply-To: <377334.rc2100758733@nixpkgs.nixlore.dev>
References: <377334@nixpkgs.nixlore.dev> <377334.rc2100758733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377334#discussion_r2100969856
X-GitHub-Login: ezrizhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -11,23 +11,34 @@
> [...]
> +      postPatch
> +      ;
> +    hash = "sha256-msIXeN8t8Dm3RUkw4woZIMn7wXxw/0jVl8oFmkPJbrA=";
>    };
>  
> +  postPatch = ''
> +    sed -i 's/9\.12\.0/9.15.9/g' package.json
> +  '';

we should probably edit the PR summary bullet point to reflect this, and could you also put the two bullet point in the *git* commit message after the `wrangler: 3.80.1 -> 4.16.0` so its in the tree history? e.g., https://github.com/ezrizhu/nixpkgs/commit/c2ef848936cd85bce7c2a4ba2e4707388bed89b1
