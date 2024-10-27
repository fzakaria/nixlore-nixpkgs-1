From: "aware70" <aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: init at 0.4.8
Date: Sun, 27 Oct 2024 21:23:12 +0000
Message-ID: <316266.rc1818185093@nixpkgs.nixlore.dev>
In-Reply-To: <316266.rc1818016959@nixpkgs.nixlore.dev>
References: <316266@nixpkgs.nixlore.dev> <316266.rc1818016959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316266#discussion_r1818185093
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/meteorology/supercell-wx/default.nix b/pkgs/applications/science/meteorology/supercell-wx/default.nix
> @@ -0,0 +1,158 @@
> [...]
> +    # Prevents using some Qt scripts that seemed to break the install step. Fixes missing link to some targets.
> +    ./patches/fix-cmake-install.patch
> +    # }}}
> +
> +    # These may be submitted upstream {{{
> +    ./patches/add-cstdint.patch # use <cstdint> for GCC 13 compatibility
> +    ./patches/fix-zoned-time.patch # fix ambiguity of some date/chrono functions in GCC 13
> +    ./patches/fix-audio-codec-setup.patch # fix apparent logic error when checking for supported audio codecs on launch

Ah, the patch included here missed a change to solve this issue more generally that was incorporated into the merged fix. Your other suggestion to fetch the patch directly may address this, although it could depend on your system configuration.
