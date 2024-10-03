From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 11:59:26 +0000
Message-ID: <346043.rc1786098689@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.6a54c7f6c92d@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.6a54c7f6c92d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786098689
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/update-source-releases.sh b/pkgs/os-specific/darwin/apple-source-releases/update-source-releases.sh
> @@ -0,0 +1,85 @@
> [...]
> +        git clone --no-checkout "https://github.com/apple-oss-distributions/$package.git" ../source &> /dev/null
> +        pushd ../source > /dev/null
> +        packageTag=$(git tag --points-at "$packageCommit")
> +        popd > /dev/null
> +        rm -rf ../source
> +    fi
> +
> +    packageVersion=${packageTag##$package-}

https://www.shellcheck.net/wiki/SC2295; `$package` here needs quoting or it gets interpreted as Bash pattern syntax…
