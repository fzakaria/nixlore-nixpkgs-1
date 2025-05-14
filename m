From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: default withCoreText to true on darwin
Date: Wed, 14 May 2025 19:31:17 +0000
Message-ID: <406734.rc2089602820@nixpkgs.nixlore.dev>
In-Reply-To: <406734.rc2087295983@nixpkgs.nixlore.dev>
References: <406734@nixpkgs.nixlore.dev> <406734.rc2087295983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406734#discussion_r2089602820
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18879,7 +18879,9 @@ self: super: with self; {
>  
>    weasel = callPackage ../development/python-modules/weasel { };
>  
> -  weasyprint = callPackage ../development/python-modules/weasyprint { };
> +  weasyprint = callPackage ../development/python-modules/weasyprint {
> +    harfbuzz = pkgs.harfbuzz.override { withCoreText = stdenv.hostPlatform.isDarwin; };

Also related: #399662 - it seems I was almost there, but somehow it didn't build for me...
