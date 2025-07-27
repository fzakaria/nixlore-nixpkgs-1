From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datalad: 1.2.1 -> 1.2.2, add missing runtime dependency, remove obsolete substitution, add maintainer
Date: Sun, 27 Jul 2025 18:43:45 +0000
Message-ID: <387986.rc2234094620@nixpkgs.nixlore.dev>
In-Reply-To: <387986.patch.3ff9afad433d@nixpkgs.nixlore.dev>
References: <387986@nixpkgs.nixlore.dev> <387986.patch.3ff9afad433d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387986#discussion_r2234094620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
> @@ -120,9 +121,11 @@ buildPythonPackage rec {
> [...]
>    postInstall = ''
>      installShellCompletion --cmd datalad \
> -         --bash <($out/bin/datalad shell-completion) \
> -         --zsh  <($out/bin/datalad shell-completion)
> -    wrapProgram $out/bin/datalad --prefix PYTHONPATH : "$PYTHONPATH"
> +      --bash <($out/bin/datalad shell-completion) \
> +      --zsh  <($out/bin/datalad shell-completion)
> +    wrapProgram $out/bin/datalad \

Are we double wrapping those binaries now?
