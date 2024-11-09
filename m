From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jpilot: init at 2.0.2
Date: Sat, 09 Nov 2024 13:47:36 +0000
Message-ID: <350040.rc1835377198@nixpkgs.nixlore.dev>
In-Reply-To: <350040.patch.981f762fefc7@nixpkgs.nixlore.dev>
References: <350040@nixpkgs.nixlore.dev> <350040.patch.981f762fefc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350040#discussion_r1835377198
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jpilot/package.nix b/pkgs/by-name/jp/jpilot/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  preConfigure = ''
> +    NOCONFIGURE=1 ./autogen.sh
> +  '';
> +
> +  configureFlags = [ "--with-pilot-prefix=${pilot-link}" ];
> +
> +  meta = {

Please fix darwin build error
```
       > ld: framework not found IOKit
```
or set platforms = linux.

Edit: actually the build fails for the dependency pilot-link.
