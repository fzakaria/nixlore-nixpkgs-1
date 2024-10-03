From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 11:58:45 +0000
Message-ID: <346043.rc1786097908@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.6a54c7f6c92d@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.6a54c7f6c92d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786097908
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/update-source-releases.sh b/pkgs/os-specific/darwin/apple-source-releases/update-source-releases.sh
> @@ -0,0 +1,85 @@
> [...]
> +pushd "$workdir" > /dev/null
> +
> +git clone --branch "$tag" https://github.com/apple-oss-distributions/distribution-macOS.git &> /dev/null
> +cd distribution-macOS
> +
> +for package in "${packages[@]}"; do
> +    # If the tag exists in `release.json`, use that as an optimization to avoid downloading unnecessarily from Github.
> +    packageTag=$(cat release.json | jq -r '.projects[] | select(.project == "'$package'") | .tag')

`$package` here is unquoted. It might be nicer to use double quotes for this whole expression, but a better approach may be to pass `--arg package "$package"`, which lets you reference `$package` directly in the code and obviates all quoting issues.

Also, you can just pass `release.json` to `jq` here; no need for `cat`.
