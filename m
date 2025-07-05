From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.examples: Add rust.rustcTarget for ppc64-elfv1
Date: Sat, 05 Jul 2025 20:06:01 +0000
Message-ID: <422748.rc2187657248@nixpkgs.nixlore.dev>
In-Reply-To: <422748.rc2187631130@nixpkgs.nixlore.dev>
References: <422748@nixpkgs.nixlore.dev> <422748.rc2187631130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422748#discussion_r2187657248
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -23,6 +23,7 @@ rec {
>  
>    ppc64-elfv1 = {
>      config = "powerpc64-unknown-linux-gnuabielfv1";
> +    rust.rustcTarget = "powerpc64-unknown-linux-gnu";

The rust prebuilt archive for bootstrapping is ELFv1, and the different ELF versions use differently-named dynamic linker names, so I think the archive wouldn't be runnable in an ELFv2 stdenv and some cross setup would need to be done?

Also, it looks like our `rustc` can't generate ELFv2 object code on glibc powerpc64 currently anyway: https://github.com/NixOS/nixpkgs/issues/416907
