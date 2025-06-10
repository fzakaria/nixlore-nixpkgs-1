From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/nixpkgs-vet: add badFiles and conflictingPaths checks
Date: Tue, 10 Jun 2025 13:05:29 +0000
Message-ID: <415551.rc2137854435@nixpkgs.nixlore.dev>
In-Reply-To: <415551.patch.247d5623795d@nixpkgs.nixlore.dev>
References: <415551@nixpkgs.nixlore.dev> <415551.patch.247d5623795d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415551#discussion_r2137854435
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/nixpkgs-vet.nix b/ci/nixpkgs-vet.nix
> @@ -29,5 +29,23 @@ runCommand "nixpkgs-vet"
> [...]
> +    if [[ -n $badFiles ]]; then
> +      echo "Nixpkgs is not allowed to use <nixpkgs> to refer to itself."
> +      echo "The offending files:"
> +      echo "$badFiles"
> +      exit 1
> +    fi
> +
> +    # TODO: Upstream into nixpkgs-vet

https://github.com/NixOS/nixpkgs-vet/issues/166
