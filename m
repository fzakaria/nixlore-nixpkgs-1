From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitcoin and bitcoin-knots (gpg) verification
Date: Fri, 08 Aug 2025 03:28:02 +0000
Message-ID: <425555.rc2261854908@nixpkgs.nixlore.dev>
In-Reply-To: <425555.patch.24a5c97c3dee@nixpkgs.nixlore.dev>
References: <425555@nixpkgs.nixlore.dev> <425555.patch.24a5c97c3dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425555#discussion_r2261854908
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin-knots/default.nix b/pkgs/applications/blockchains/bitcoin-knots/default.nix
> @@ -58,6 +67,68 @@ stdenv.mkDerivation rec {
> [...]
> +            mkdir -m 700 -p $GNUPGHOME
> +            gpg --verbose --no-autostart --import ${file}
> +
> +            set +e
> +            sig_count=$(gpg --no-autostart --status-fd 1 --verify SHA256SUMS.asc SHA256SUMS | grep GOODSIG | wc -l)
> +            set -e
> +
> +            if [ "$good_sig_count" == "0" ]; then

 `good_sig_count` isn't the variable you used above so the signature check never causes build failure.

Your design choice to `set +e` just before the very command that would actually fail the build should the gpg signature check fail is also somewhat eyebrow raising. :smirk:

Anyhow, all kidding aside (I've seen much worse before), please correct this to make the gpg signature check failure more robust.
