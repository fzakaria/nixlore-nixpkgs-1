From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: support NIX_SSL_CERT_FILE as an impureEnvVar
Date: Wed, 11 Sep 2024 18:36:36 +0000
Message-ID: <303307.rc1755309164@nixpkgs.nixlore.dev>
In-Reply-To: <303307.patch.911aa1440f40@nixpkgs.nixlore.dev>
References: <303307@nixpkgs.nixlore.dev> <303307.patch.911aa1440f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303307#discussion_r1755309164
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/setup-hook.sh b/pkgs/data/misc/cacert/setup-hook.sh
> @@ -1,7 +1,7 @@
> -export NIX_SSL_CERT_FILE=@out@/etc/ssl/certs/ca-bundle.crt
> +export NIX_SSL_CERT_FILE="${NIX_SSL_CERT_FILE:-@out@/etc/ssl/certs/ca-bundle.crt}"

Would it make sense to check that the path in the env var is readable first before prioritizing its value over the built one?
I believe this change requires it to now be included in `extra-sandbox-paths`, which is unlikely to be the case in existing deployments using `NIX_SSL_CERT_FILE` prior to this change - and thus will suddenly point to something that doesn't exist as far as the builder is concerned.

It's worth noting that in recent versions, nix appears to [bind-mount the file at `NIX_SSL_CERT_FILE` to `/etc/ssl/certs/ca-certificates.crt`](https://github.com/NixOS/nix/blob/48477d4a3e7130c89b2ded4496c00ef74601091f/src/libstore/unix/build/local-derivation-goal.cc#L1856), which means the builder may indeed have access to it but not at the path specified in the variable. There also may be interactions with remote builders to consider too?
