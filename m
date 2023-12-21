From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] `pkgs/by-name`: Enable gradual migration checks and add `run-local.sh`
Date: Thu, 21 Dec 2023 22:32:19 +0000
Message-ID: <274591.rc1434563069@nixpkgs.nixlore.dev>
In-Reply-To: <274591.patch.e130ee33a11a@nixpkgs.nixlore.dev>
References: <274591@nixpkgs.nixlore.dev> <274591.patch.e130ee33a11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274591#discussion_r1434563069
X-GitHub-Login: l0b0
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

The cleanup commands should generally be set up *before* the command which creates the resource, so that if the resource is created but the command returns a non-zero exit code for some other reason the cleanup still happens. (In case of `mktemp -d` the command is atomic, but in general the commands aren't.)
