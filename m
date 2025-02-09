From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timidity: fix symlink permissions for Darwin build
Date: Sun, 09 Feb 2025 07:38:50 +0000
Message-ID: <380440.rc1948028073@nixpkgs.nixlore.dev>
In-Reply-To: <380440.rc1947938039@nixpkgs.nixlore.dev>
References: <380440@nixpkgs.nixlore.dev> <380440.rc1947938039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380440#discussion_r1948028073
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/timidity/default.nix b/pkgs/tools/misc/timidity/default.nix
> @@ -114,9 +114,10 @@ stdenv.mkDerivation rec {
>      cp ${./timidity.cfg} $out/share/timidity/timidity.cfg
>      substituteAllInPlace $out/share/timidity/timidity.cfg
>      tar --strip-components=1 -xf $instruments -C $out/share/timidity/
> +    # All but one of the symlinks in the instruments tarball have their permissions set to 0000.
> +    # This causes problems on systems like Darwin that actually use symlink permissions.
> +    chmod -Rh u+rwX $out/share/timidity/

> Should I limit this change to Darwin? It doesn't hurt anything on Linux, but it does cause rebuilds.
> 
> Might also be necessary on at least FreeBSD, if that's still supported at all.

I think it is OK like this. Even Linux users want normal permissions for symlinks there. Also it helps everyone that the amount of platform specific logic is minimal.
