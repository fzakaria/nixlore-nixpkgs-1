From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Tue, 03 Dec 2024 06:47:42 +0000
Message-ID: <317026.rc1867139334@nixpkgs.nixlore.dev>
In-Reply-To: <317026.rc1866792711@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.rc1866792711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1867139334
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/src/builder.rs b/pkgs/by-name/in/install-grub-ng/src/builder.rs
> @@ -0,0 +1,153 @@
> +mod appearance;
> +mod entries;
> +mod install;
> +
> +use std::{
> +    collections::HashSet,
> +    fmt::Write as _,

This is required for `write(ln)!` unfortunately as otherwise it introduces a name conflict with `std::io::Write`
