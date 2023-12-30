From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: init at 0.3.3
Date: Sat, 30 Dec 2023 04:13:01 +0000
Message-ID: <277459.rc1438468114@nixpkgs.nixlore.dev>
In-Reply-To: <277459.patch.39dc8f893c3a@nixpkgs.nixlore.dev>
References: <277459@nixpkgs.nixlore.dev> <277459.patch.39dc8f893c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277459#discussion_r1438468114
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    pname = "treedome-ui";
> +
> +    offlineCache = fetchYarnDeps {
> +      yarnLock = "${src}/yarn.lock";
> +      sha256 = "sha256-rV5jKKnbMutaG5o8gRKgs/uoKwbIkxAPIcx6VWG7mm4=";
> +    };
> +
> +    packageJSON = "${src}/package.json";

This will cause a build failure when IFD is disabled - I think this is why the CI is currently failing on this PR. I've worked around this before by adding the repo's `package.json` to nixpkgs and pointing it at that - much like you've already done with `Cargo.lock`.
