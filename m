From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 13:12:56 +0000
Message-ID: <346043.rc1786202416@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.556790248f75@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.556790248f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786202416
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/scripts/lock-sdk-deps.sh b/pkgs/by-name/ap/apple-sdk/scripts/lock-sdk-deps.sh
> @@ -0,0 +1,75 @@
> [...]
> +        git clone --no-checkout "https://github.com/apple-oss-distributions/$package.git" ../source &> /dev/null
> +        pushd ../source > /dev/null
> +        packageTag=$(git tag --points-at "$packageCommit")
> +        popd > /dev/null
> +        rm -rf ../source
> +    fi
> +
> +    packageVersion=${packageTag##$package-}

(Same comment as for source releases.)
