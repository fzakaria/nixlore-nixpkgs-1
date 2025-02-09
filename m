From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timidity: fix symlink permissions for Darwin build
Date: Sun, 09 Feb 2025 07:48:41 +0000
Message-ID: <380440.rc1948029616@nixpkgs.nixlore.dev>
In-Reply-To: <380440.rc1947938039@nixpkgs.nixlore.dev>
References: <380440@nixpkgs.nixlore.dev> <380440.rc1947938039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380440#discussion_r1948029616
X-GitHub-Login: Rhys-T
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

Got it. Wanted to check, because I was worried that it would end up rebuilding half the system or something for absolutely no reason since Linux doesn't even do permissions for symlinks.
