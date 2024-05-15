From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 06:06:24 +0000
Message-ID: <311836.rc1600992543@nixpkgs.nixlore.dev>
In-Reply-To: <311836.patch.888dee445d72@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.patch.888dee445d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1600992543
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +      makeFlags = [
> +        "STRIP=-s" # flag to install, not command
> +        "-B"
> +      ];
> +
> +      # amd64 not x86_64 for this on unlike NetBSD
> +      MACHINE_ARCH = "amd64";

You may, but are not required to, make this more generic sooner rather than later. I've heard openbsd has the best hardware support for other architectures out of all the bsds!
