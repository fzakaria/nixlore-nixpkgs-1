From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sat, 14 Jun 2025 10:10:33 +0000
Message-ID: <403839.rc2146807673@nixpkgs.nixlore.dev>
In-Reply-To: <403839.rc2134654126@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.rc2134654126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2146807673
X-GitHub-Login: mightyiam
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

Okay, diffs are nicer to work with but applied.
