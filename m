From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn: bump from .NET 6 to 8, add support for 9
Date: Sat, 30 Nov 2024 23:41:24 +0000
Message-ID: <360598.rc1864670250@nixpkgs.nixlore.dev>
In-Reply-To: <360598.rc1864666344@nixpkgs.nixlore.dev>
References: <360598@nixpkgs.nixlore.dev> <360598.rc1864666344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360598#discussion_r1864670250
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omnisharp-roslyn/update.sh b/pkgs/by-name/om/omnisharp-roslyn/update.sh
> @@ -14,7 +14,10 @@ if [[ "$new_version" == "$old_version" ]]; then
> [...]
> -cd ../../../..
> +pushd ../../../..
>  update-source-version omnisharp-roslyn "${new_version//v}"
>  
>  $(nix-build -A omnisharp-roslyn.fetch-deps --no-out-link)
> +popd
> +
> +nixfmt deps.nix

Reverted, thanks for your effort in the linked issue!
