From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cup-docker: drop
Date: Thu, 10 Jul 2025 13:22:00 +0000
Message-ID: <424038.rc2197724708@nixpkgs.nixlore.dev>
In-Reply-To: <424038.patch.008c9eea9a5b@nixpkgs.nixlore.dev>
References: <424038@nixpkgs.nixlore.dev> <424038.patch.008c9eea9a5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424038#discussion_r2197724708
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
> @@ -8,56 +8,66 @@
> [...]
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-ciH3t2L2eJhk1+JXTqEJSuHve8OuVod7AuQ3iFWmKRE=";
>    };
> -  web = stdenvNoCC.mkDerivation (finalAttrs: {
> -    pname = "${pname}-web";
> -    inherit version src;
> +
> +  web = stdenvNoCC.mkDerivation{

I don't really agree with this since this would cause the main derivation to always be dependent on the web derivation. IE rebuilds. I think you may need to add something to make this conditional.
