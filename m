From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tbb_2021: 2021.11.0 -> 2021.13.0; shorten name; move to by-name
Date: Mon, 16 Jun 2025 16:04:54 +0000
Message-ID: <402508.rc2150368634@nixpkgs.nixlore.dev>
In-Reply-To: <402508.rc2150197344@nixpkgs.nixlore.dev>
References: <402508@nixpkgs.nixlore.dev> <402508.rc2150197344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402508#discussion_r2150368634
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -7,9 +7,9 @@
>    ninja,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "tbb";
> -  version = "2021.11.0";
> +  version = "2021.13.0";

Note that changing this version would also cause `tbb_2021_11`, which is a top-level alias that many other packages reference directly, to install this version `tbb_2021_13`:

https://github.com/Saterfield990/nixpkgs/blob/a7f8900f6f8ecbfc36d0543d945a64693a77b075/pkgs/top-level/all-packages.nix#L6105

So I think the best thing to do here is to keep the `default.nix` here as-is, then add `2021_13.nix` under the `tbb/` dir as a new version. Then add a new top-level alias for it in the same spot that I link to.

Can you make that change @Saterfield990?

Then either in a separate commit or PR we can update all existing packages that reference `tbb_2021_11` to use `tbb_2021_13`, and if there is breakage found, at least those dependent packages can roll back to `_11`.
