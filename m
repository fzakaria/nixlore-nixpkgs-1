From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {ungoogled-,}chromium: 120.0.6099.129 -> 120.0.6099.199, improve and move `recompressTarball`
Date: Thu, 04 Jan 2024 18:13:20 +0000
Message-ID: <278603.rc1442104026@nixpkgs.nixlore.dev>
In-Reply-To: <278603.rc1442084885@nixpkgs.nixlore.dev>
References: <278603@nixpkgs.nixlore.dev> <278603.rc1442084885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278603#discussion_r1442104026
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/recompress-tarball.nix b/pkgs/applications/networking/browsers/chromium/recompress-tarball.nix
> @@ -0,0 +1,47 @@
> [...]
> +  # behind this.
> +  downloadToTemp = false;
> +
> +  nativeBuildInputs = [ zstd ];
> +
> +  postFetch = ''
> +    cat "$downloadedFile" \
> +    | xz -d --threads=$NIX_BUILD_CORES \

I see, not a blocker for me so you don't have to elaborate.
