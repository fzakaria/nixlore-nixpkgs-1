From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asitop -> macpm: fix python application build (Darwin-only) and migrate to maintained fork 'macpm'
Date: Mon, 14 Apr 2025 16:29:47 +0000
Message-ID: <397213.rc2042499367@nixpkgs.nixlore.dev>
In-Reply-To: <397213.rc2041113676@nixpkgs.nixlore.dev>
References: <397213@nixpkgs.nixlore.dev> <397213.rc2041113676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397213#discussion_r2042499367
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macpm/package.nix b/pkgs/by-name/ma/macpm/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    humanize
> +    psutil
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/visualcjy/macpm";
> +    description = "Perf monitoring CLI tool for Apple Silicon; previously named 'asitop'";
> +    platforms = platforms.darwin;

This package actually works on all darwin platforms, and also  did in my test? @Aleksanaa Any specific reason to restrict this to only aarch64-darwin?
