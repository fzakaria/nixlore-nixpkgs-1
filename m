From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multipass: 1.14.0 -> 1.15.0
Date: Tue, 10 Dec 2024 15:16:33 +0000
Message-ID: <363626.rc1878293935@nixpkgs.nixlore.dev>
In-Reply-To: <363626.patch.be677db1b394@nixpkgs.nixlore.dev>
References: <363626@nixpkgs.nixlore.dev> <363626.patch.be677db1b394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363626#discussion_r1878293935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multipass/update.sh b/pkgs/by-name/mu/multipass/update.sh
> @@ -0,0 +1,86 @@
> [...]
> +    sri_hash="$(nix-prefetch-github canonical grpc --rev "${commit_hash}" --fetch-submodules | jq -r '.hash')"
> +
> +    sed -i "s|rev = \".*$|rev = \"${commit_hash}\";|" "$multipass_dir/multipassd.nix"
> +    sed -i "s|hash = \".*$|hash = \"${sri_hash}\";|" "$multipass_dir/multipassd.nix"
> +}
> +
> +
> +LATEST_TAG="$(curl -s https://api.github.com/repos/canonical/multipass/releases/latest | jq -r '.tag_name')"

This should optionally take a GITHUB_TOKEN. Please see other update scripts on how to do that.
