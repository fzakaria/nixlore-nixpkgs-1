From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snipe-it: convert to buildComposerProject
Date: Mon, 16 Oct 2023 15:48:16 +0000
Message-ID: <261432.rc1360886965@nixpkgs.nixlore.dev>
In-Reply-To: <261432.patch.d91c530a552c@nixpkgs.nixlore.dev>
References: <261432@nixpkgs.nixlore.dev> <261432.patch.d91c530a552c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261432#discussion_r1360886965
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/snipe-it/default.nix b/pkgs/servers/web-apps/snipe-it/default.nix
> @@ -1,52 +1,52 @@
> [...]
>    version = "6.2.2";
>  
>    src = fetchFromGitHub {
>      owner = "snipe";
> -    repo = pname;
> -    rev = "v${version}";
> -    sha256 = "11i9ijkl7am5k48y7r5k6nki2827cd7mw3dr1xj8dvb8diwaskqi";
> +    repo = finalAttrs.pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
