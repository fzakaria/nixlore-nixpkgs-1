From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Fri, 02 May 2025 19:54:12 +0000
Message-ID: <386514.rc2072084410@nixpkgs.nixlore.dev>
In-Reply-To: <386514.rc2071899565@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev> <386514.rc2071899565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#discussion_r2072084410
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-keyring/package.nix b/pkgs/by-name/gn/gnome-keyring/package.nix
> @@ -61,32 +66,37 @@ stdenv.mkDerivation rec {
> [...]
> -    "--enable-ssh-agent"
> -    # cross compilation requires these paths to be explicitly declared:
> -    "LIBGCRYPT_CONFIG=${lib.getExe' (lib.getDev libgcrypt) "libgcrypt-config"}"
> -    "SSH_ADD=${lib.getExe' openssh "ssh-add"}"
> -    "SSH_AGENT=${lib.getExe' openssh "ssh-agent"}"
> +    "-Dssh-agent=true"
> +    # TODO: enable socket activation
> +    "-Dsystemd=disabled"

https://github.com/NixOS/nixpkgs/pull/379731 is in the review queue after this PR.
