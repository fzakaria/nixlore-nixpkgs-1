From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libguestfs: move to by-name, 1.50.1 -> 1.54.0
Date: Thu, 17 Oct 2024 18:41:08 +0000
Message-ID: <349339.rc1805258677@nixpkgs.nixlore.dev>
In-Reply-To: <349339.patch.5af4b22885ae@nixpkgs.nixlore.dev>
References: <349339@nixpkgs.nixlore.dev> <349339.patch.5af4b22885ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349339#discussion_r1805258677
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
> @@ -129,9 +135,11 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>    configureFlags = [
> +    "--enable-daemon"
> +    "--enable-install-daemon"
>      "--disable-appliance"
> -    "--disable-daemon"
>      "--with-distro=NixOS"
> +    "CPPFLAGS=-I${libxml2.dev}/include/libxml2"

Nit: I think `lib.getDev libxml` is preferred over `libxml.dev`.
