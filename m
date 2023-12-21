From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] `pkgs/by-name`: Enable gradual migration checks and add `run-local.sh`
Date: Thu, 21 Dec 2023 22:38:40 +0000
Message-ID: <274591.rc1434566173@nixpkgs.nixlore.dev>
In-Reply-To: <274591.rc1434563069@nixpkgs.nixlore.dev>
References: <274591@nixpkgs.nixlore.dev> <274591.rc1434563069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274591#discussion_r1434566173
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/scripts/run-local.sh b/pkgs/test/nixpkgs-check-by-name/scripts/run-local.sh
> @@ -0,0 +1,68 @@
> [...]
> +        eval "${cleanup_commands[i]}"
> +    done
> +    trace "Done"
> +}
> +trap cleanup exit
> +
> +tmp=$(mktemp -d)
> +cleanup_commands+=('rmdir "$tmp"')

Ah good point! Done in 206361ab3889aeaee4428d8cd2e175cbdc5fbdc7
