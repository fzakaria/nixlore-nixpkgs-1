From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] space-cadet-pinball: Improve packaging
Date: Sat, 16 Nov 2024 00:13:16 +0000
Message-ID: <354555.rc1844718858@nixpkgs.nixlore.dev>
In-Reply-To: <354555.patch.5ebcfc742d00@nixpkgs.nixlore.dev>
References: <354555@nixpkgs.nixlore.dev> <354555.patch.5ebcfc742d00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354555#discussion_r1844718858
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/space-cadet-pinball/package.nix b/pkgs/by-name/sp/space-cadet-pinball/package.nix
> @@ -6,71 +6,77 @@
> [...]
> +    # Disable building a universal binary on Darwin, otherwise the cc wrapper passing -arch breaks the build
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "arm64;x86_64" ""
> +  '';
> +
> +  # Darwin needs a custom installPhase since it is excluded from the cmake install
>    # https://github.com/k4zmu2a/SpaceCadetPinball/blob/0f88e43ba261bc21fa5c3ef9d44969a2a079d0de/CMakeLists.txt#L221
> +  # This builds a bundle similar to what upstream's build script produces

Could you link the upstream build script that I assume you have taken the steps out of?

That's useful in case it changes in the future.
