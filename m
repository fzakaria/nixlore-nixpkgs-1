From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nekoray: refactor source fetching and geodata copying
Date: Fri, 15 Nov 2024 13:06:34 +0000
Message-ID: <338390.rc1843731224@nixpkgs.nixlore.dev>
In-Reply-To: <338390.rc1843390149@nixpkgs.nixlore.dev>
References: <338390@nixpkgs.nixlore.dev> <338390.rc1843390149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338390#discussion_r1843731224
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
> @@ -18,72 +18,40 @@
> [...]
> +      mv $out nekoray
> +      mkdir $out
> +      mv nekoray $out/nekoray
> +      cd $out/nekoray
> +
> +      substituteInPlace libs/get_source.sh --replace-fail \
> +          './libs/get_source.sh' '. ./libs/get_source.sh'
> +      . ./libs/get_source.sh

Doesn't seem to help.
The error seems to be
`unable to read tree (e396733db4de15266f0cfdb43c392aca0759324a)`
when `sing-quic` is being checked out....
not sure why it's happening

tried doing it outside of the nix build-env, still doesn't work, but seems to crash the shell
