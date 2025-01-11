From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fertilizer: init at 0.3.0
Date: Sat, 11 Jan 2025 15:55:56 +0000
Message-ID: <366988.rc1912071532@nixpkgs.nixlore.dev>
In-Reply-To: <366988.rc1911871449@nixpkgs.nixlore.dev>
References: <366988@nixpkgs.nixlore.dev> <366988.rc1911871449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366988#discussion_r1912071532
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fertilizer/package.nix b/pkgs/by-name/fe/fertilizer/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    requests-mock
> +  ];
> +
> +  pythonImportsCheck = [ "fertilizer" ];
> +
> +  meta = {
> +    description = "Cross-seeding tool for music";
> +    homepage = "https://github.com/moleculekayak/fertilizer";

We must not rely on `src`'s attributes to set `changelog` (see #367739).

Edit: ah, forgot this was a python package when commenting, so technically not an issue due to not being able to use the `finalAttrs` idiom.

I'd still like to avoid it, because of the aforementioned issue (i.e: for consistency).
