From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] git: 2.50.0 -> 2.50.1
Date: Tue, 08 Jul 2025 18:25:58 +0000
Message-ID: <423553.rc2193187021@nixpkgs.nixlore.dev>
In-Reply-To: <423553.patch.6c00ea29367c@nixpkgs.nixlore.dev>
References: <423553@nixpkgs.nixlore.dev> <423553.patch.6c00ea29367c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423553#discussion_r2193187021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
> @@ -303,6 +303,7 @@ stdenv.mkDerivation (finalAttrs: {
>        mkdir -p $out/share/git
>        cp -a contrib $out/share/git/
>        mkdir -p $out/share/bash-completion/completions
> +      rm -f $out/share/bash-completion/completions/git

```suggestion
      rm $out/share/bash-completion/completions/git
```
Don't we want to notice if the file vanishes?
