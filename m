From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: experiment with a hook based alternative to buildGoModule
Date: Fri, 29 Nov 2024 22:12:17 +0000
Message-ID: <353526.rc1863961339@nixpkgs.nixlore.dev>
In-Reply-To: <353526.patch.daec2ca2cde7@nixpkgs.nixlore.dev>
References: <353526@nixpkgs.nixlore.dev> <353526.patch.daec2ca2cde7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353526#discussion_r1863961339
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/build-hook.sh b/pkgs/build-support/go/build-hook.sh
> @@ -0,0 +1,140 @@
> [...]
> +    IFS=' ' read -r -a excludedArr <<<$excludedPackages
> +    printf -v excludedAlternates '%s\\|' "${excludedArr[@]}"
> +    excludedAlternates=${excludedAlternates%\\|} # drop final \| added by printf
> +    exclude+='\|'"$excludedAlternates"
> +  fi
> +  exclude+='\)'
> +
> +  buildGoDir() {

IIRC, Bash doesn't support nested function declaration. Let's flatten the definition of these Bash functions.
