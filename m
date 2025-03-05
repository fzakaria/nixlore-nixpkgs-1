From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] element-{web,desktop}: 1.11.91 -> 1.11.95
Date: Wed, 05 Mar 2025 02:30:42 +0000
Message-ID: <381196.rc1980583320@nixpkgs.nixlore.dev>
In-Reply-To: <381196.patch.1a5f1ddb7113@nixpkgs.nixlore.dev>
References: <381196@nixpkgs.nixlore.dev> <381196.patch.1a5f1ddb7113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381196#discussion_r1980583320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
> @@ -42,29 +42,34 @@ stdenv.mkDerivation (
> [...]
>      nativeBuildInputs = [
>        yarn
> -      fixup-yarn-lock
>        nodejs
> +      typescript
>        makeWrapper
>        jq
> +      nodePackages_latest.prettier

Can we use the normal, none latest version? Also is prettier available outside of nodePackages?

But more importantly: why do we need a linter to build it? Can we somehow slip the linting?
