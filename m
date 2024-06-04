From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syslinux: use nixpkgs' gnu-efi
Date: Tue, 04 Jun 2024 21:49:07 +0000
Message-ID: <317169.rc1626639071@nixpkgs.nixlore.dev>
In-Reply-To: <317169.rc1626569596@nixpkgs.nixlore.dev>
References: <317169@nixpkgs.nixlore.dev> <317169.rc1626569596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317169#discussion_r1626639071
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
> @@ -65,6 +67,8 @@ stdenv.mkDerivation {
>        "0018-prevent-pow-optimization.patch"
>        "26f0e7b2"
>        "sha256-dVzXBi/oSV9vYgU85mRFHBKuZdup+1x1BipJX74ED7E=")
> +    # Fixes build with "modern" gnu-efi
> +    ./import-efisetjmp.patch

Yes, sorry to put this on "our" PR, but I actually was curious about the current recommendations. My recollections were to not vendor patches. (Though personally, I think all patches not produced by upstreams should be vendored for increased reliability and discoverability...)
