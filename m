From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csvlens: init at 0.5.1
Date: Wed, 10 Jan 2024 14:44:26 +0000
Message-ID: <279499.rc1447482875@nixpkgs.nixlore.dev>
In-Reply-To: <279499.rc1445994714@nixpkgs.nixlore.dev>
References: <279499@nixpkgs.nixlore.dev> <279499.rc1445994714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279499#discussion_r1447482875
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csvlens/package.nix b/pkgs/by-name/cs/csvlens/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "csvlens";
> +  version = "0.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "YS-L";
> +    repo = "csvlens";
> +    rev = "refs/tags/v${version}";

Some packages have branch names that look like tags.
For example, `v0.6` as a development branch and `v0.6` as a release tag.
I like to explicitly add `refs/tags/` because these are confusing.
