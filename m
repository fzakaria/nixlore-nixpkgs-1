From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Sun, 31 Aug 2025 17:28:54 +0000
Message-ID: <417048.rc2312558242@nixpkgs.nixlore.dev>
In-Reply-To: <417048.patch.ee00dfdb2e51@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev> <417048.patch.ee00dfdb2e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#discussion_r2312558242
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
> @@ -1,26 +1,226 @@
> [...]
> -  src = fetchurl releaseData.${system} or throwSystem;
> +  src = fetchFromGitHub {
> +    owner = "laurent22";
> +    repo = "joplin";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    postFetch = ''
> +      # there's a file with a weird name that causes a hash mismatch on darwin
> +      rm $out/packages/app-cli/tests/support/photo*

Ugh, UTF-8 filenames apparently get normalised differently on different platforms...
I guess this is fine if those files are not actually used.
