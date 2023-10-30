From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: init chapter on fhs binaries
Date: Mon, 30 Oct 2023 21:21:14 +0000
Message-ID: <264433.rc1376816378@nixpkgs.nixlore.dev>
In-Reply-To: <264433.patch.48dbb2ae90be@nixpkgs.nixlore.dev>
References: <264433@nixpkgs.nixlore.dev> <264433.patch.48dbb2ae90be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264433#discussion_r1376816378
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/fhs.chapter.md b/nixos/doc/manual/configuration/fhs.chapter.md
> @@ -0,0 +1,199 @@
> [...]
> +the so-called "dynamic linker" in a fixed location, e.g.
> +`/lib64/ld-linux-x86-64.so.2` depending on the platform. They might also expect
> +a number of "system" libraries to be provided by the environment. In "FHS"
> +distributions these are deployed in `/usr/lib`, and paths to them are
> +discovered by the dynamic linker through the `/etc/ld.so.conf` file. These
> +files are not available in NixOS by default.
> +
> +NixOS provides the `programs.nix-ld.enable` option which deploys a proxy where

You immediately describe the workaround, without saying when to use this. I'd start this paragraph more like "If you want to run non-nix-built binaries without having to patch the interpreter field, you can set …, which does …"

And I'd probably also mention if it's okay to patch binaries, you're usually better off of using patchelf, or autopatchelfhook - and link to that manual section.
