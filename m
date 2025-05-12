From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sta: unbreak on darwin
Date: Mon, 12 May 2025 01:12:26 +0000
Message-ID: <406304.rc2083684322@nixpkgs.nixlore.dev>
In-Reply-To: <406304.patch.baf6ebeba5f6@nixpkgs.nixlore.dev>
References: <406304@nixpkgs.nixlore.dev> <406304.patch.baf6ebeba5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406304#discussion_r2083684322
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/sta/package.nix b/pkgs/by-name/st/sta/package.nix
> @@ -16,8 +19,40 @@ stdenv.mkDerivation {
> [...]
> +    expected=$(printf "3\t1\t1\t3\t1\t0\t0\t")
> +    if [ "$res" != "$expected" ]; then
> +      echo "error: got '$res' as output, expected '$expected'"
> +      exit 1
> +    fi
> +
> +    touch "$out"
> +  '';

Could probably just remove this now that we're running the proper tests. WDYT?
