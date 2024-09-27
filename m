From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Cups browsed 2.x
Date: Fri, 27 Sep 2024 09:57:23 +0000
Message-ID: <338374.rc1778357964@nixpkgs.nixlore.dev>
In-Reply-To: <338374.patch.09cfe983c20a@nixpkgs.nixlore.dev>
References: <338374@nixpkgs.nixlore.dev> <338374.patch.09cfe983c20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338374#discussion_r1778357964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcupsfilters/package.nix b/pkgs/by-name/li/libcupsfilters/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    mupdf # used for mutool
> +  ] ++ lib.optionals withAvahi [ avahi ];
> +
> +  configureFlags = [
> +    "--with-mutool-path=${lib.getBin mupdf}/bin/mutool"
> +    "--with-gs-path=${lib.getBin ghostscript}/bin/gs"
> +    "--with-ippfind-path=${lib.getBin cups}/bin/ippfind"
> +    "--with-shell=${stdenv.shell}"

not sure if runtimeShell is more correct here
