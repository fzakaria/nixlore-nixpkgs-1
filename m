From: "iosmanthus" <iosmanthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] follow: 0.2.0-beta.2 -> 0.3.7
Date: Thu, 20 Mar 2025 05:38:17 +0000
Message-ID: <383051.rc2004844628@nixpkgs.nixlore.dev>
In-Reply-To: <383051.rc2002558798@nixpkgs.nixlore.dev>
References: <383051@nixpkgs.nixlore.dev> <383051.rc2002558798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383051#discussion_r2004844628
X-GitHub-Login: iosmanthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/follow/package.nix b/pkgs/by-name/fo/follow/package.nix
> @@ -57,6 +56,8 @@ stdenv.mkDerivation rec {
>      };
>    };
>  
> +  dontCheckForBrokenSymlinks = true;

I could arrange that.

> > Yes this works around it and the package builds, but it would be better to understand why does symlinks were broken, if its an upstream issue we sheuld report it. I'll check it soon if you're busy.
> 
> This can be done in a follow up PR, I don't want to delay this package update which also aims to make the package work again.
> 
> The broken symlink error was caused by subprojects having a link to the main .env file, which should be created from .env.example at a development stage, for production we already have the env variables, so we can delete the subprojects' .env symlink.
> 
> I think the packaging could be improved overall, currently the whole source directory is copied to out, and all the generated node_modules, which is overall 1.9G. Can we build an asar out of it, wrap it with electron and only ship that, has anybody attempted it before?
