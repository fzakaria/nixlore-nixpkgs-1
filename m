From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Wed, 04 Dec 2024 08:11:59 +0000
Message-ID: <317026.rc1868922814@nixpkgs.nixlore.dev>
In-Reply-To: <317026.rc1866834057@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.rc1866834057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1868922814
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/src/config.rs b/pkgs/by-name/in/install-grub-ng/src/config.rs
> @@ -0,0 +1,292 @@
> [...]
> +use roxmltree::{Document, Node};
> +
> +use crate::grub::FsIdentifier;
> +
> +config! {
> +  'a;
> +  grub: Option<&'a Path> => grub,
> +  grub_target: Option<&'a Path> => grubTarget,

Serde doesn't really have a standard API that parses *normal* XML well, let alone the weird format that `builtins.toXML` generates. I think we should really just switch to a saner format like JSON
