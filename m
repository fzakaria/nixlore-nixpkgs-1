From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Wed, 14 Aug 2024 14:45:02 +0000
Message-ID: <332612.rc1717074776@nixpkgs.nixlore.dev>
In-Reply-To: <332612.rc1716004344@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.rc1716004344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1717074776
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installShellFiles/setup-hook.sh b/pkgs/by-name/in/installShellFiles/setup-hook.sh
> @@ -233,3 +233,26 @@ installShellCompletion() {
> [...]
> +        fi
> +        local basename
> +        basename=$(stripHash "$path") # use stripHash in case it's a nix store path
> +
> +        local outRoot
> +        outRoot=${!outputBin:?}
> +
> +        install -Dm755 -T "$path" "${outRoot}/bin/$basename" || return

It was introduced in https://github.com/NixOS/nixpkgs/commit/43dade238f39f. @matthewbauer had some commentary on that commit.

Note that `installManPage` is the only one with that questionable pattern. I'm pretty against this error swallowing behavior. There's no rationale in the original commit, and it's liable to look right and be wrong, which is ... not great.
