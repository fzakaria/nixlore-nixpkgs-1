From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.NetSNMP: add patch to support modern SHA algorithms for authentication
Date: Fri, 25 Oct 2024 13:09:25 +0000
Message-ID: <349861.rc1816656972@nixpkgs.nixlore.dev>
In-Reply-To: <349861.patch.b44ec15ebc3d@nixpkgs.nixlore.dev>
References: <349861@nixpkgs.nixlore.dev> <349861.patch.b44ec15ebc3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349861#discussion_r1816656972
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -19213,7 +19213,40 @@ with self; {
> [...]
> +        export NIX_REDIRECTS=/etc/protocols=${pkgs.iana-etc}/etc/protocols
> +        export LD_PRELOAD=${pkgs.libredirect}/lib/libredirect.so
> +      '');
> +    propagatedBuildInputs = [
> +      CryptDES
> +      CryptRijndael
> +      DigestHMAC
> +      DigestSHA

`DigestSHA` is in perl core, so you don't need to list it here
