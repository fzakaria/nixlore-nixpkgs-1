From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Wed, 14 Aug 2024 01:14:35 +0000
Message-ID: <332612.rc1716175083@nixpkgs.nixlore.dev>
In-Reply-To: <332612.rc1716004344@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.rc1716004344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1716175083
X-GitHub-Login: AndersonTorres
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

Well, this is the same construction on `installManPage`.
