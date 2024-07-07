From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sun, 07 Jul 2024 00:25:44 +0000
Message-ID: <307880.rc1667500590@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667487558@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667487558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667500590
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctools/package.nix b/pkgs/by-name/cc/cctools/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +    ./0001-Fix-build-issues-with-misc-redo_prebinding.c.patch
> +    # Use libcd_is_blob_a_linker_signature as defined in the libcodedirectory.h header
> +    ./0002-Rely-on-libcd_is_blob_a_linker_signature.patch
> +    # cctools uses availability checks for `utimensat`, but it checks the wrong version.
> +    # Also, provide a definition to avoid implicit function definition errors.
> +    ./0003-Fix-utimensat-compatability-with-the-10.12-SDK.patch
> +    # Use the nixpkgs clang’s path as the prefix.
> +    ./0004-Use-nixpkgs-clang-with-the-assembler-driver.patch

Thanks for the suggestion. I went with a variation of this patch. I left the `LOCALLIB` part out to keep the diff size down and assigned the prefixes as `@<package>@/bin/` since that’s what the code expects from the prefix.
