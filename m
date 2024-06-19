From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartcat: init at 1.3.0
Date: Wed, 19 Jun 2024 13:03:47 +0000
Message-ID: <320821.rc1646170205@nixpkgs.nixlore.dev>
In-Reply-To: <320821.rc1645294481@nixpkgs.nixlore.dev>
References: <320821@nixpkgs.nixlore.dev> <320821.rc1645294481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320821#discussion_r1646170205
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartcat/package.nix b/pkgs/by-name/sm/smartcat/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "efugier";
> +    repo = "smartcat";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-iCtNNKXo0peGGUaQXKaaYaEo7MAL70PX0BAWPERNmlo=";
> +  };
> +
> +  cargoLock.lockFile = "${src}/Cargo.lock";

The lockfile is read into the nix evaluator ("import"):

https://github.com/NixOS/nixpkgs/blob/5a8c65e118c36697efb1fcec3093d915dd68a8ff/pkgs/build-support/rust/import-cargo-lock.nix#L43-L46

which depends on a derivation (`src`, which uses `fetchFromGitHub`), which is why this ends up being IFD
