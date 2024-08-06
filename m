From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rrdtool: 1.8.0 -> 1.9.0
Date: Tue, 06 Aug 2024 14:46:02 +0000
Message-ID: <330953.rc1705673739@nixpkgs.nixlore.dev>
In-Reply-To: <330953.rc1705646160@nixpkgs.nixlore.dev>
References: <330953@nixpkgs.nixlore.dev> <330953.rc1705646160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330953#discussion_r1705673739
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rr/rrdtool/package.nix b/pkgs/by-name/rr/rrdtool/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      rev = "v${version}";
> +      hash = "sha256-CPbSu1mosNlfj2nqiNVH14a5C5njkfvJM8ix3X3aP8E=";
> +    };
> +
> +    # Fix darwin build
> +    patches = lib.optional stdenv.isDarwin (fetchpatch {
> +      url = "https://github.com/oetiker/rrdtool-1.x/pull/1262.patch";
> +      hash = "sha256-aP0rmDlILn6VC8Tg7HpRXbxL9+KD/PRTbXnbQ7HgPEg=";

Good question. I'm not sure whether we have a best practice for this. As you pointed out, the PR is already merged and shouldn't change. 
I just googled a bit and tried it myself, but a merged PR [seems to be locked](https://stackoverflow.com/questions/12674304/github-reopening-a-merged-pull-request) forever, so this should be fine.
