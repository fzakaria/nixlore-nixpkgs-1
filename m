From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 20:57:32 +0000
Message-ID: <346043.rc1786836995@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786101682@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786101682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786836995
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/update-source-releases.sh b/pkgs/os-specific/darwin/apple-source-releases/update-source-releases.sh
> @@ -0,0 +1,85 @@
> [...]
> +
> +    packageHash=$(nix --extra-experimental-features nix-command hash path "$package-$packageTag")
> +
> +    cat <<-EOF > "$workdir/package.json"
> +    {
> +        "$package": { "version": "$packageVersion", "hash": "$packageHash" }
> +    }
> +EOF

I can drop the `-`, but the formatting doesn’t matter. I just need a file with some JSON that I can pass to `jq --slurpfile`. `jq` will pretty print it by default.
