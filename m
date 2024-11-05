From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.flax: 0.9.0 -> 0.10.1
Date: Tue, 05 Nov 2024 19:00:37 +0000
Message-ID: <353862.rc1829865250@nixpkgs.nixlore.dev>
In-Reply-To: <353862.patch.981dbd7f40ca@nixpkgs.nixlore.dev>
References: <353862@nixpkgs.nixlore.dev> <353862.patch.981dbd7f40ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353862#discussion_r1829865250
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flaxlib/default.nix b/pkgs/development/python-modules/flaxlib/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  inherit (flax) src;
> +
> +  sourceRoot = "${src.name}/flaxlib";
> +
> +  postPatch = ''
> +    expected_version="${version}"
> +    actual_version=$(grep -oP '(?<=version = ")[^"]*' Cargo.toml)

I think using tomlq (part of yq) here would be more robust
