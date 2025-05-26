From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] doc/rl2505: move variants to 25.05
Date: Mon, 26 May 2025 04:58:05 +0000
Message-ID: <411008.rc2106511129@nixpkgs.nixlore.dev>
In-Reply-To: <411008.rc2106507336@nixpkgs.nixlore.dev>
References: <411008@nixpkgs.nixlore.dev> <411008.rc2106507336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411008#discussion_r2106511129
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -3,7 +3,11 @@
>  ## Highlights {#sec-nixpkgs-release-25.11-highlights}
> 
> -- Added `allowVariants` to gate availability of package sets like `pkgsLLVM`, `pkgsMusl`, `pkgsZig`, etc. This option will be removed in a future release.
> +- The initial work to support native compilation on LoongArch64 has completed, with further changes currently
> +  in preparation. In accordance with the [Software Development and Build Convention for LoongArch Architectures](https://github.com/loongson/la-softdev-convention),
> +  this release sets the default march level to `la64v1.0`, covering the desktop and server processors of 3X5000
> +  and newer series. However, embedded chips without LSX (Loongson SIMD eXtension), such as 2K0300 SoC, are not
> +  supported. `pkgsCross.loongarch64-linux-embedded` can be used to build software and systems for these platforms.

Yeah, I thought that PR was backported so I kept the line lol. Will remove the change. The conflict didn't look like it was going to add these lines when I viewed things.
