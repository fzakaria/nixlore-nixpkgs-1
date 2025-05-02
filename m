From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Fri, 02 May 2025 19:53:08 +0000
Message-ID: <386514.rc2072083306@nixpkgs.nixlore.dev>
In-Reply-To: <386514.rc2009215210@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev> <386514.rc2009215210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#discussion_r2072083306
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-keyring/package.nix b/pkgs/by-name/gn/gnome-keyring/package.nix
> @@ -61,32 +66,37 @@ stdenv.mkDerivation rec {
> [...]
> +    "-Dssh-agent=true"
> +    # TODO: enable socket activation
> +    "-Dsystemd=disabled"
> +    "--cross-file=${writeText "crossfile.ini" ''
> +      [binaries]
> +      ssh-add = '${lib.getExe' openssh "ssh-add"}'
> +      ssh-agent = '${lib.getExe' openssh "ssh-agent"}'
> +    ''}"

Not sure if INI format even supports escaping. Decided to go with the templating for simplicity and that is also what all other uses of `--cross-file` do.
