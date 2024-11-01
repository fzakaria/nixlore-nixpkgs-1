From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: init at 0.4.8
Date: Fri, 01 Nov 2024 22:28:18 +0000
Message-ID: <316266.rc1826346500@nixpkgs.nixlore.dev>
In-Reply-To: <316266.patch.e05745ad5fec@nixpkgs.nixlore.dev>
References: <316266@nixpkgs.nixlore.dev> <316266.patch.e05745ad5fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316266#discussion_r1826346500
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supercell-wx/package.nix b/pkgs/by-name/su/supercell-wx/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +
> +    # These may be submitted upstream {{{
> +    ./patches/add-cstdint.patch # use <cstdint> for GCC 13 compatibility
> +    ./patches/fix-zoned-time.patch # fix ambiguity of some date/chrono functions in GCC 13
> +    # fix apparent logic error when checking for supported audio codecs on launch
> +    (fetchpatch {
> +      name = "fix-audio-codec-setup.diff";
> +      url = "https://patch-diff.githubusercontent.com/raw/dpaulat/supercell-wx/pull/223.diff";

Usually we do not reference a PR directly. The content of the patch may change if the PR is updated. Since this PR is merged, you can fetch the patches from the master branch.
