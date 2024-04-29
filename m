From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdnf: init at 3.5.6
Date: Mon, 29 Apr 2024 09:21:02 +0000
Message-ID: <307698.rc1582761115@nixpkgs.nixlore.dev>
In-Reply-To: <307698.patch.5e7025bb2eab@nixpkgs.nixlore.dev>
References: <307698@nixpkgs.nixlore.dev> <307698.patch.5e7025bb2eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307698#discussion_r1582761115
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdnf/package.nix b/pkgs/by-name/td/tdnf/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +      --replace '/etc/motdgen.d' '$out/etc/motdgen.d'
> +    substituteInPlace client/tdnf.pc.in \
> +      --replace-fail 'libdir=''${prefix}/@CMAKE_INSTALL_LIBDIR@' 'libdir=@CMAKE_INSTALL_FULL_LIBDIR@'
> +    substituteInPlace tools/cli/lib/tdnf-cli-libs.pc.in \
> +      --replace-fail 'libdir=''${prefix}/@CMAKE_INSTALL_LIBDIR@' 'libdir=@CMAKE_INSTALL_FULL_LIBDIR@'
> +  '';
> +
> +  meta = with lib; {

Using `with lib;` is an anti-pattern.
