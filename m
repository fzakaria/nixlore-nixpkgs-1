From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sun, 06 Jul 2025 13:27:09 +0000
Message-ID: <371092.rc2188276301@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2187032597@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2187032597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2188276301
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -143,6 +143,18 @@ in
> [...]
> +    url = "https://github.com/managarm/gcc/commit/092cb31af8ed12dbecc02327444f030a7c40c344.diff";
> +    hash = "sha256-Ix95v0UxC73tfW2UliWiRgS0wC1wVUo5waM38qFlRFM=";
> +  })
> +  (fetchpatch {
> +    url = "https://github.com/managarm/gcc/commit/b5cdfff8afc4a668e65541eec5b512d080116a43.diff";
> +    hash = "sha256-0xbw/vRbUvsIIhXM8iyAxm2FWXDnYXblAJ1gFEgeOPg=";
> +  })
> +]

Ok so patches are not quite ready to be submitted and nobody is working on improving them right now, but the changes they want to do seem to be Managarm-specific (not for linux-mlibc) as I understand. The 2 commits I cherry-picked are pretty much as simple as it gets so probably not many changes needed for them. Basically it's blocked by patches I didn't cherry-pick. I think it's safe to use these patches. I don't think it makes sense for Managarm to submit these to gcc before the rest of the patches are ready so I say we should keep these patches in nixpkgs until Managarm submits them along with the rest of the patches.

I think I want to vendor these patches in, because I'm worried commit hashes might change in the future. I also have a one-line patch for loongarch64 that I want to add.
