From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syslinux: use nixpkgs' gnu-efi
Date: Tue, 04 Jun 2024 21:45:14 +0000
Message-ID: <317169.rc1626635958@nixpkgs.nixlore.dev>
In-Reply-To: <317169.rc1626569596@nixpkgs.nixlore.dev>
References: <317169@nixpkgs.nixlore.dev> <317169.rc1626569596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317169#discussion_r1626635958
X-GitHub-Login: raboof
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

> Aren't we supposed to prefer `fetchpatch` to dumping patches in Nixpkgs? (TBF I don't know what is the current recommended way to handle this, if there is any...)

I originally referred to your commit but pulled it in on @SuperSandro2000's request above :) .

From some recent chat in the 'security discussion' matrix channel (sorry I don't have a reference right now) my impression was that we prefer `fetchpatch` for changes that have been merged, but for PRs it seems like more of a grey area: if the PR is closed, squashed or rebased the commit might eventually get garbage collected. Since this was a fairly trivial change I figured it makes sense to just embed it.

I agree it would be good to have clearer recommendations on this in `CONTRIBUTING.md`.
