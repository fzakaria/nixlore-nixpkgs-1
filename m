From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryujinx: 1.1.1385 -> 1.1.1398, fix updater script
Date: Tue, 24 Sep 2024 03:26:43 +0000
Message-ID: <343969.rc1772507267@nixpkgs.nixlore.dev>
In-Reply-To: <343969.patch.87a679db4d89@nixpkgs.nixlore.dev>
References: <343969@nixpkgs.nixlore.dev> <343969.patch.87a679db4d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343969#discussion_r1772507267
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/ryujinx/updater.sh b/pkgs/by-name/ry/ryujinx/updater.sh
> @@ -68,7 +68,8 @@ cd ../../../..
>  
>  if [[ "${1-default}" != "--deps-only" ]]; then
>      SHA="$(nix-prefetch-git https://github.com/ryujinx/ryujinx --rev "$COMMIT" --quiet | jq -r '.sha256')"
> -    update-source-version ryujinx "$NEW_VERSION" "$SHA" --rev="$COMMIT"
> +    SRI=$(nix --experimental-features nix-command hash to-sri sha256:0rxg9an3ibp12d96rb2fkm3jidmnyjhvl492hl25z1jdm28kycyw)

Why's this particular hash?
