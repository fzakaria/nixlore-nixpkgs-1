From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datalad: 1.2.1 -> 1.2.2, add missing runtime dependency, remove obsolete substitution, add maintainer
Date: Sun, 05 Oct 2025 13:23:17 +0000
Message-ID: <387986.rc2404483941@nixpkgs.nixlore.dev>
In-Reply-To: <387986.patch.3ff9afad433d@nixpkgs.nixlore.dev>
References: <387986@nixpkgs.nixlore.dev> <387986.patch.3ff9afad433d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387986#discussion_r2404483941
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
> @@ -120,9 +121,11 @@ buildPythonPackage rec {
> [...]
>      installShellCompletion --cmd datalad \
> -         --bash <($out/bin/datalad shell-completion) \
> -         --zsh  <($out/bin/datalad shell-completion)
> -    wrapProgram $out/bin/datalad --prefix PYTHONPATH : "$PYTHONPATH"
> +      --bash <($out/bin/datalad shell-completion) \
> +      --zsh  <($out/bin/datalad shell-completion)
> +    wrapProgram $out/bin/datalad \
> +      --prefix PATH : "${git-annex}/bin:$PATH" \

I think this might accidentally be duplicating the path

```suggestion
      --prefix PATH : "${git-annex}/bin" \
```
