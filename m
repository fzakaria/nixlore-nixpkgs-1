From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-keyring: support cross compilation
Date: Wed, 15 May 2024 08:52:38 +0000
Message-ID: <311773.rc1601227949@nixpkgs.nixlore.dev>
In-Reply-To: <311773.patch.1ad936e7ce78@nixpkgs.nixlore.dev>
References: <311773@nixpkgs.nixlore.dev> <311773.patch.1ad936e7ce78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311773#discussion_r1601227949
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-keyring/default.nix b/pkgs/desktops/gnome/core/gnome-keyring/default.nix
> @@ -63,6 +63,9 @@ stdenv.mkDerivation rec {
>      # gnome-keyring doesn't build with ssh-agent by default anymore, we need to
>      # switch to using gcr https://github.com/NixOS/nixpkgs/issues/140824
>      "--enable-ssh-agent"
> +    "LIBGCRYPT_CONFIG=${lib.getExe' (lib.getDev libgcrypt) "libgcrypt-config"}"

Please mention these are for cross in a comment or they will be likely removed in the future.
