From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] devmode: refactor, modernize
Date: Mon, 16 Jun 2025 13:49:28 +0000
Message-ID: <409766.rc2150061950@nixpkgs.nixlore.dev>
In-Reply-To: <409766.patch.14986e657344@nixpkgs.nixlore.dev>
References: <409766@nixpkgs.nixlore.dev> <409766.patch.14986e657344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409766#discussion_r2150061950
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devmode/package.nix b/pkgs/by-name/de/devmode/package.nix
> @@ -1,123 +1,122 @@
> [...]
> 
> -  export out_link="$tmpdir/result"
> -  export serve="$tmpdir/serve"
> -  mkdir $serve
> -  export error_page_relative=error.html
> -  export error_page_absolute=$serve/$error_page_relative
> -  ${lib.getExe error-page} "building …" > $error_page_absolute
> +    mkdir "$serve"

This is redundant given the next mkdir
