From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Sat, 13 Jul 2024 11:56:28 +0000
Message-ID: <325540.rc1676814520@nixpkgs.nixlore.dev>
In-Reply-To: <325540.rc1676556732@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.rc1676556732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1676814520
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -133,10 +148,20 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
> +  # https://github.com/LostRuins/koboldcpp/blob/0fc18d2d82633d107a85c5ba725f665c8228e1c7/Makefile#L136
> +  # https://github.com/LostRuins/koboldcpp/blob/0fc18d2d82633d107a85c5ba725f665c8228e1c7/Makefile#L73C1-L73C69
> +  # Remove `warning: argument unused during compilation: '-s' [-Wunused-command-line-argument]` on Darwin
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace-warn "-march=native" "" \
> +      --replace-warn "-mtune=native" "" \
> +      --replace-warn " -s " " "

That's really handy. Well, I was looking at the log with `NIX_DEBUG`, and indeed it removes `native` automatically. So, patching the Makefile for that is pointless, although it is confusing since the print from KoboldCpp is misleading.
