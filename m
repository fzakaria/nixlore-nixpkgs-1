From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamin, fileschanged: remove
Date: Sun, 01 Sep 2024 13:33:06 +0000
Message-ID: <305197.rc1740106283@nixpkgs.nixlore.dev>
In-Reply-To: <305197.patch.bc4dad0dcf91@nixpkgs.nixlore.dev>
References: <305197@nixpkgs.nixlore.dev> <305197.patch.bc4dad0dcf91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305197#discussion_r1740106283
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/codeblocks/default.nix b/pkgs/applications/editors/codeblocks/default.nix
> @@ -119,7 +119,11 @@ stdenv.mkDerivation rec {
>    preConfigure = "substituteInPlace ./configure --replace /usr/bin/file ${file}/bin/file";
>    postConfigure = lib.optionalString stdenv.isLinux "substituteInPlace libtool --replace ldconfig ${stdenv.cc.libc.bin}/bin/ldconfig";
>    configureFlags = [ "--enable-pch=no" ] ++ lib.optionals contribPlugins [
> -    ("--with-contrib-plugins" + lib.optionalString stdenv.isDarwin "=all,-FileManager,-NassiShneiderman")
> +    (
> +      "--with-contrib-plugins"

`all` is the implicit default so this will try to build filemanager (depending on gamin) on `!linux && !darwin`.
