From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alist: add update.nix
Date: Sat, 23 Nov 2024 16:15:21 +0000
Message-ID: <358335.rc1855219451@nixpkgs.nixlore.dev>
In-Reply-To: <358335.rc1855162632@nixpkgs.nixlore.dev>
References: <358335@nixpkgs.nixlore.dev> <358335.rc1855162632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358335#discussion_r1855219451
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alist/update.sh b/pkgs/by-name/al/alist/update.sh
> @@ -0,0 +1,27 @@
> [...]
> +if [[ "$oldVersion" == "$version" ]]; then
> +    echo "Already up to date!"
> +    exit 0
> +fi
> +
> +update-source-version alist $webVersion --source-key=web --version-key=webVersion
> +
> +update-source-version alist $version

> using `nix-update` will cause `webVersion` to be overwritten. The solution is to run `update-source-version` for web after `nix-update` to ensure that `webVersion` is correct.

Please add a comment about this.
