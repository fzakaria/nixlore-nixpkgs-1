From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] opentabletdriver: 0.6.4.0-unstable-2024-11-25 -> 0.6.5.0
Date: Fri, 20 Dec 2024 17:59:28 +0000
Message-ID: <366791.rc1894232870@nixpkgs.nixlore.dev>
In-Reply-To: <366791.rc1894218121@nixpkgs.nixlore.dev>
References: <366791@nixpkgs.nixlore.dev> <366791.rc1894218121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366791#discussion_r1894232870
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentabletdriver/update.sh b/pkgs/by-name/op/opentabletdriver/update.sh
> @@ -1,23 +1,8 @@
> [...]
> -eval "$(nix-build -A opentabletdriver.fetch-deps --no-out-link)"
> -
> -cd "$(dirname "${BASH_SOURCE[0]}")"
> -nixfmt deps.nix
> +prev_version=$(nix eval --raw -f. opentabletdriver.version)
> +nix-update opentabletdriver
> +[[ $(nix eval --raw -f. opentabletdriver.version) == "$prev_version" ]] ||
> +  "$(nix-build . -A opentabletdriver.fetch-deps --no-out-link)"

`nix-update` (and therefore `nix-update-script`) supports many language frameworks and updates pnpm/npm/rust/go/... hashes and deps, but not nuget deps. I plan to get into nix-update and implement it one day :)
