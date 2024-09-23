From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgpkg: init at 0.43.1
Date: Mon, 23 Sep 2024 09:58:17 +0000
Message-ID: <336558.rc1771100397@nixpkgs.nixlore.dev>
In-Reply-To: <336558.rc1740612039@nixpkgs.nixlore.dev>
References: <336558@nixpkgs.nixlore.dev> <336558.rc1740612039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336558#discussion_r1771100397
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imgpkg/package.nix b/pkgs/by-name/im/imgpkg/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "carvel-dev";
> +    repo = "imgpkg";
> +    rev = "v${version}";
> +    hash = "sha256-n8v27FpFpx0PBu/cCHgq128+fAjSGTEdLCG/g7MHCVg";
> +  };
> +in
> +buildGoModule {
> +  inherit pname version src;

In the interest of not nitpicking, I'd agree with either style. However, `rec` is [definitely on its way out](https://github.com/NixOS/nixpkgs/issues/315337), and shouldn't be recommended anymore. Ideally, one would use `finalAttrs` if the builder supports it, or `let...in` if not. As the official Nix documentation explicitly recommends against overusing `rec`, I believe that `let...in` or `finalAttrs` is the ideal solution here, but Sandro has far more review experience than me so I'll defer to his judgement.

Keep `rec`, for now. Once a greater consensus is reached, we can do a massive tree-wide to remove it.
