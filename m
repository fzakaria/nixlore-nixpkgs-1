From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 12:02:05 +0000
Message-ID: <346043.rc1786101682@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.6a54c7f6c92d@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.6a54c7f6c92d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786101682
X-GitHub-Login: emilazy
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

`<<-` only suppresses leading tabs(!), not spaces. This doesn’t do what you want it to do.

Perhaps consider using a `jq` expression here with `--argstr` to avoid that issue and any quoting ones? Though that might not produce the exact formatting you want.
