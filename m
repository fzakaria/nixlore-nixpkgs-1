From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: refactor; 0.25.1 -> 0.27.2; nixos/stash: init
Date: Sun, 29 Dec 2024 15:07:44 +0000
Message-ID: <323231.rc1899147829@nixpkgs.nixlore.dev>
In-Reply-To: <323231.patch.8814ab8ab5a0@nixpkgs.nixlore.dev>
References: <323231@nixpkgs.nixlore.dev> <323231.patch.8814ab8ab5a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323231#discussion_r1899147829
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
> @@ -1,50 +1,137 @@
> [...]
> -    x86_64-darwin = {
> -      url = "https://github.com/stashapp/stash/releases/download/v${version}/stash-macos";
> -      hash = "sha256-W8+rgqWUDTOB8ykGO2GL9tKEjaDXdx9LpFg0TAtJsxM=";
> -    };
> +  src = fetchFromGitHub {
> +    owner = "stashapp";
> +    repo = "stash";
> +    rev = "refs/tags/v${version}";

`tag = "v${version}"`
