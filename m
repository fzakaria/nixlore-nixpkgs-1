From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mptcpd: generate config declaratively
Date: Mon, 06 Jul 2026 19:27:20 +0000
Message-ID: <395893.rc3531539260@nixpkgs.nixlore.dev>
In-Reply-To: <395893.rc3531517550@nixpkgs.nixlore.dev>
References: <395893@nixpkgs.nixlore.dev> <395893.rc3531517550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395893#discussion_r3531539260
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mptcpd/package.nix b/pkgs/by-name/mp/mptcpd/package.nix
> @@ -47,9 +47,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    configureFlags = [
> +    "--sysconfdir=/etc"
>      "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
>    ];
>  
> +  installFlags = [
> +    # The NixOS module generates /etc/mptcpd/mptcpd.conf declaratively.
> +    "pkgsysconfdir=$(TMPDIR)/mptcpd"

just keep mptcpd.conf even though we dont use it?
