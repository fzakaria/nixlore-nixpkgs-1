From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.rect-mark: adopted by AndersonTorres
Date: Mon, 22 Jul 2024 23:27:20 +0000
Message-ID: <329248.rc1687240275@nixpkgs.nixlore.dev>
In-Reply-To: <329248.patch.2923c0c14a33@nixpkgs.nixlore.dev>
References: <329248@nixpkgs.nixlore.dev> <329248.patch.2923c0c14a33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329248#discussion_r1687240275
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/rect-mark/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/rect-mark/default.nix
> @@ -1,12 +1,16 @@
> [...]
>  
> -melpaBuild rec {
> +let
>    pname = "rect-mark";
>    version = "1.4";
> +in
> +melpaBuild {
> +  inherit pname version;

nit: `pname` is used only once, no need to be put in `let`
