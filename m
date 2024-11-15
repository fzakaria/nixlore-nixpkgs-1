From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.clang: move add-nostdlibinc-flag.patch to cc-wrapper
Date: Fri, 15 Nov 2024 12:28:03 +0000
Message-ID: <356162.rc1843691377@nixpkgs.nixlore.dev>
In-Reply-To: <356162.patch.7047ba9ccbdf@nixpkgs.nixlore.dev>
References: <356162@nixpkgs.nixlore.dev> <356162.patch.7047ba9ccbdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356162#discussion_r1843691377
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -629,6 +629,12 @@ stdenvNoCC.mkDerivation {
>        echo " -L${libcxx_solib}" >> $out/nix-support/cc-ldflags
>      ''
>  
> +    ## Prevent the compiler from seeing /usr/include. There is a desire to
> +    # achieve this through alternate means. See discussion in NixOS/nixpkgs#191152.

The Darwin‐related content from the comment above the conditional in the other file should move here (just the “on macOS … hopefully shouldn’t matter” bit should be fine).
