From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sun, 08 Jun 2025 11:52:43 +0000
Message-ID: <403839.rc2134654126@nixpkgs.nixlore.dev>
In-Reply-To: <403839.patch.5186921dedc5@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.patch.5186921dedc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2134654126
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -82,6 +86,24 @@ checkConfigOutput() {
> [...]
>  }
> 
> +checkJsonOutput() {
> +  local path=$1
> +  local actual expected diff
> +  actual="$(local-nix-instantiate -A actual "$path")"
> +  expected="$(local-nix-instantiate -A expected "$path")"
> +  diff=$(jd <(echo "$actual") <(echo "$expected") || true)

This introduces an additional dependency `jd-diff-patch` I am not sure how we want to go about this.
Previously i could just run `modules.sh`, with this change i need to load the tool into my shell first.
I don't like doing this manually.
