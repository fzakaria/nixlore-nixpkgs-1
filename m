From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Fri, 12 Jul 2024 23:29:23 +0000
Message-ID: <325540.rc1676556732@nixpkgs.nixlore.dev>
In-Reply-To: <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1676556732
X-GitHub-Login: SomeoneSerge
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

TIL: cc-wrapper siltently filters out all `-m.*=native` flags, unless you specifically tell it not to https://github.com/NixOS/nixpkgs/blob/4b6a0890371976e066083789f3039c6f78af95d6/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L121-L134

But maybe it doesn't hurt to keep the patch anyway (the alternative is to replace the patch with a comment acknowledging that there's a bunch of -march=native's in the Makefile, but they're no-ops thanks to the wrapper)
