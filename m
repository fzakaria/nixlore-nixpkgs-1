From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv/freebsd: revive
Date: Fri, 21 Jun 2024 07:32:36 +0000
Message-ID: <311795.rc1648539520@nixpkgs.nixlore.dev>
In-Reply-To: <311795.rc1648509006@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev> <311795.rc1648509006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795#discussion_r1648539520
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/bootstrap-files.nix b/pkgs/stdenv/freebsd/bootstrap-files.nix
> @@ -0,0 +1,105 @@
> [...]
> +        mkdir nix-support
> +        for dir in $requisites; do
> +          cd "$dir/nix-support" 2>/dev/null || continue
> +          for f in $(find . -type f); do
> +            mkdir -p "$base/nix-support/$(dirname $f)"
> +            cat $f >>"$base/nix-support/$f"
> +          done
> +        done

Yes, cacert needs the setup hook.
