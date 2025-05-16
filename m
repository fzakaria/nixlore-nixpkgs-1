From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Fri, 16 May 2025 07:48:15 +0000
Message-ID: <379731.rc2092523788@nixpkgs.nixlore.dev>
In-Reply-To: <379731.patch.940f85fe3e41@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.patch.940f85fe3e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2092523788
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-keyring/package.nix b/pkgs/by-name/gn/gnome-keyring/package.nix
> @@ -64,13 +62,8 @@ stdenv.mkDerivation rec {
>    configureFlags = [
>      "--with-pkcs11-config=${placeholder "out"}/etc/pkcs11/" # installation directories
>      "--with-pkcs11-modules=${placeholder "out"}/lib/pkcs11/"
> -    # gnome-keyring doesn't build with ssh-agent by default anymore, we need to
> -    # switch to using gcr https://github.com/NixOS/nixpkgs/issues/140824
> -    "--enable-ssh-agent"

I noticed that `$out/etc/xdg/autostart/gnome-keyring-ssh.desktop` is still around, and causing the env var to be set still. It might be necessary to remove it in `postFixup` to really disable everything.
