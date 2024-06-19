From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartcat: init at 1.3.0
Date: Wed, 19 Jun 2024 13:21:40 +0000
Message-ID: <320821.rc1646195037@nixpkgs.nixlore.dev>
In-Reply-To: <320821.rc1645294481@nixpkgs.nixlore.dev>
References: <320821@nixpkgs.nixlore.dev> <320821.rc1645294481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320821#discussion_r1646195037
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

> Probably safe to assume that's a given any time you pass a path as an argument to a builder

Not necessarily - but lockfiles are a special case, because those dependencies need to be fetched in advance, so nix needs to read the lockfile to know what to fetch. And there are some language ecosystems where IFD is permitted (haskell and R?) so it's case-by-case really
