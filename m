From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 13:12:50 +0000
Message-ID: <346043.rc1786202277@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.556790248f75@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.556790248f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786202277
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/scripts/lock-sdk-deps.sh b/pkgs/by-name/ap/apple-sdk/scripts/lock-sdk-deps.sh
> @@ -0,0 +1,75 @@
> [...]
> +pushd "$workdir" > /dev/null
> +
> +git clone --branch "$tag" https://github.com/apple-oss-distributions/distribution-macOS.git &> /dev/null
> +cd distribution-macOS
> +
> +for package in "${packages[@]}"; do
> +    # If the tag exists in `release.json`, use that as an optimization to avoid downloading unnecessarily from Github.
> +    packageTag=$(cat release.json | jq -r '.projects[] | select(.project == "'$package'") | .tag')

(Same comment as for source releases.)
