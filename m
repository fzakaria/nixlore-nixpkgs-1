From: "thedaringdev" <thedaringdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Brave: add arm64 support
Date: Sat, 30 Mar 2024 15:24:08 +0000
Message-ID: <298042.rc1545435358@nixpkgs.nixlore.dev>
In-Reply-To: <298042.rc1545432699@nixpkgs.nixlore.dev>
References: <298042@nixpkgs.nixlore.dev> <298042.rc1545432699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298042#discussion_r1545435358
X-GitHub-Login: thedaringdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/update.sh b/pkgs/applications/networking/browsers/brave/update.sh
> @@ -1,5 +1,38 @@
> [...]
> +    | sed -r -n 's/^Version: (.*)/\1/p' | head -n1)"
> +hashAmd64="$(nix hash to-sri --type sha256 \
> +    $(curl -sL https://brave-browser-apt-release.s3.brave.com/dists/stable/main/binary-amd64/Packages \
> +    | sed -r -n 's/^SHA256: (.*)/\1/p' | head -n1)
> +)"
> +
> +cat >$SCRIPT_DIR/default.nix << EOF
> +{ hostPlatform, callPackage }: {

Yes, I used it to create the current version of the `default.nix`
