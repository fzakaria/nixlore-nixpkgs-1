From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adobe-reader: drop
Date: Mon, 02 Jun 2025 09:20:51 +0000
Message-ID: <411841.rc2120547222@nixpkgs.nixlore.dev>
In-Reply-To: <411841.patch.80d5523ade61@nixpkgs.nixlore.dev>
References: <411841@nixpkgs.nixlore.dev> <411841.patch.80d5523ade61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411841#discussion_r2120547222
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -107,7 +107,7 @@ Now that this is out of the way. To add a package to Nixpkgs:
>  
>     - XML::Simple, a Perl module: [`pkgs/top-level/perl-packages.nix`](top-level/perl-packages.nix) (search for the `XMLSimple` attribute). Most Perl modules are so simple to build that they are defined directly in `perl-packages.nix`; no need to make a separate file for them.
>  
> -   - Adobe Reader: [`pkgs/applications/misc/adobe-reader/default.nix`](applications/misc/adobe-reader/default.nix). Shows how binary-only packages can be supported. In particular the `postFixup` phase uses `patchelf` to set the RUNPATH and ELF interpreter of the executables so that the right libraries are found at runtime.
> +   - Discord Game SDK: [`pkgs/by-name/di/discord-gamesdk/package.nix`](./by-name/di/discord-gamesdk/package.nix). Shows how binary-only packages can be supported. In particular, the `autoPatchelfHook` is used to set the RUNPATH and ELF interpreter of the executables so that the right libraries are found at runtime.


* The `adobe-reader` example shown there was explicit and required much less context.  I was so pleased to just find that while searching for some helpful examples from my local `nixpkgs` clone in a package description.  It was just what I needed as the package i was trying also contains too many libs in its `patchelf --print-needed`.

	https://github.com/NixOS/nixpkgs/blob/2f8b917c22be8a51a756793bd7944e880aef196b/pkgs/applications/misc/adobe-reader/default.nix#L28-L31
	
	https://github.com/NixOS/nixpkgs/blob/2f8b917c22be8a51a756793bd7944e880aef196b/pkgs/applications/misc/adobe-reader/default.nix#L57-L60

* It would have been good if link to the `autoPatchelfHook` documentation is shared as well.  As there are just _TOO_ many variables used in the `discord-gamesdk` example replaced in this PR.
		
	https://github.com/NixOS/nixpkgs/blob/8f8048f2c17ad84686619bd5e424de26e128ddba/pkgs/by-name/di/discord-gamesdk/package.nix#L25-L35
