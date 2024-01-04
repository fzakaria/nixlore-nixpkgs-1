From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {ungoogled-,}chromium: 120.0.6099.129 -> 120.0.6099.199, improve and move `recompressTarball`
Date: Thu, 04 Jan 2024 18:11:47 +0000
Message-ID: <278603.rc1442102666@nixpkgs.nixlore.dev>
In-Reply-To: <278603.rc1442084885@nixpkgs.nixlore.dev>
References: <278603@nixpkgs.nixlore.dev> <278603.rc1442084885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278603#discussion_r1442102666
X-GitHub-Login: emilylange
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

`xz` complains that the tarball is probably the wrong format, due to `fetchurl` inheriting the drv name for the resulting file (`$downloadedFile`).

`fetchzip` works around this by dropping the extension all together.

My notebook battery is at 3%. I can elaborate, show logs and link to code samples later, if you want me to.
