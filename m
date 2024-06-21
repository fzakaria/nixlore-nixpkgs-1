From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv/freebsd: revive
Date: Fri, 21 Jun 2024 07:05:50 +0000
Message-ID: <311795.rc1648509006@nixpkgs.nixlore.dev>
In-Reply-To: <311795.r2131922338@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev> <311795.r2131922338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795#discussion_r1648509006
X-GitHub-Login: paparodeo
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

is re-creating `nix-support` required? it looks like it adds propogated-build-inputs and setup.
