From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg: 2.4.5 -> 2.4.7
Date: Thu, 31 Oct 2024 08:17:34 +0000
Message-ID: <352434.rc1824054678@nixpkgs.nixlore.dev>
In-Reply-To: <352434.rc1823750686@nixpkgs.nixlore.dev>
References: <352434@nixpkgs.nixlore.dev> <352434.rc1823750686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352434#discussion_r1824054678
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
> @@ -38,46 +78,54 @@ stdenv.mkDerivation rec {
> [...]
> -      if [[ "$(basename $f)" == "gpg-wks-client" ]]; then continue; fi
> -      ln -s $f $out/bin/$(basename $f)
> -    done
> -  '';
> +        for f in $out/libexec/; do
> +          if [[ "$(basename $f)" == "gpg-wks-client" ]]; then continue; fi
> +          ln -s $f $out/bin/$(basename $f)
> +        done

I'm uncertain, but I'll test it without the second loop

EDIT: seems to work without the second loop as well
