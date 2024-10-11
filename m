From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apple-sdk_15: init at 15.0
Date: Fri, 11 Oct 2024 12:47:25 +0000
Message-ID: <347862.rc1796908525@nixpkgs.nixlore.dev>
In-Reply-To: <347862.patch.29e87ecdd4ee@nixpkgs.nixlore.dev>
References: <347862@nixpkgs.nixlore.dev> <347862.patch.29e87ecdd4ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347862#discussion_r1796908525
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/scripts/lock-sdk-deps.sh b/pkgs/by-name/ap/apple-sdk/scripts/lock-sdk-deps.sh
> @@ -60,7 +60,7 @@ for package in "${packages[@]}"; do
>  
>      packageHash=$(nix --extra-experimental-features nix-command hash path "$package-$packageTag")
>  
> -    pkgsjson="{\"$package\": {\"version\": \"$packageVersion\", \"hash\": \"$packageHash\"}}"
> +    pkgsjson="{\"$sdkVersion\": {\"$package\": {\"version\": \"$packageVersion\", \"hash\": \"$packageHash\"}}}"

Probably a copy-paste victim of removing `cat <<-EOF`.
