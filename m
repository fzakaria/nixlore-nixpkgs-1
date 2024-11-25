From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyocera-3500-4500: fix broken download URL
Date: Mon, 25 Nov 2024 10:15:09 +0000
Message-ID: <358536.rc1856306898@nixpkgs.nixlore.dev>
In-Reply-To: <358536.rc1856079362@nixpkgs.nixlore.dev>
References: <358536@nixpkgs.nixlore.dev> <358536.rc1856079362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358536#discussion_r1856306898
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-kyocera-3500-4500/package.nix b/pkgs/by-name/cu/cups-kyocera-3500-4500/package.nix
> @@ -22,18 +22,29 @@ stdenv.mkDerivation rec {
> [...]
>      # Steps to find the release download URL:
>      # 1. Go to https://www.kyoceradocumentsolutions.us/en/support/downloads.html
>      # 2. Search for printer model, e.g. "TASKalfa 6053ci"
>      # 3. Locate e.g. "Linux Print Driver (9.3)" in the list
>      urls = [
> -      "https://dam.kyoceradocumentsolutions.com/content/dam/gdam_dc/dc_global/executables/driver/product_085/KyoceraLinuxPackages-${date}.tar.gz"
> +      "https://www.kyoceradocumentsolutions.us/content/download-center-americas/us/drivers/drivers/MA_PA_4500ci_Linux_gz.download.gz"
> +      "https://web.archive.org/web/20241123173620/https://www.kyoceradocumentsolutions.us/content/download-center-americas/us/drivers/drivers/MA_PA_4500ci_Linux_gz.download.gz"

> The package is a fixed-output derivation, so I'm fairly comfortable about trust here.

Agreed.

> And I think describing it as a "regression" is a bit misleading, given the previous URL was on the vendor's site too. 

The point wasn't about whether or not the vendor site was first, but about permalink vs mutable URL.

> But particularly for a proprietary driver package, I'd rather use the vendor's bandwidth rather than the Wayback Machine's, where possible, not to mention the fact that I expect the vendor's site is significantly faster.

Sure, that's a good argument. But personally I'd rather have long-term reliable Nix expressions than short term fast ones. I expect the mutable URL to change on the next driver update which invalidates the Nix expression. (I think fetchurl takes the first URL that downloads successfully; it doesn't try until one has the expected hash. So the 2nd fallback URL won't be used as long as the first URL provides _something_.)

> FWIW, I had a look at a selection of packages that use the Wayback Machine as a source; they all either only use the Wayback Machine or they use the Wayback Machine as a fallback URL if the first URL fails.

The ones that put Wayback Machine last, is the first URL a permalink or not? (Actually, I don't think that matters; you'll have to convince me that having a mutable URL first is a good idea from first principles, not by how many times a (possibly bad pattern) exists in nixpkgs already :-)
