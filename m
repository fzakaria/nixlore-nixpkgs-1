From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-pijul: init
Date: Sat, 09 Aug 2025 16:06:01 +0000
Message-ID: <405600.rc2264837609@nixpkgs.nixlore.dev>
In-Reply-To: <405600.patch.38ccce56602d@nixpkgs.nixlore.dev>
References: <405600@nixpkgs.nixlore.dev> <405600.patch.38ccce56602d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405600#discussion_r2264837609
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpijul/nix-prefetch-pijul b/pkgs/build-support/fetchpijul/nix-prefetch-pijul
> @@ -0,0 +1,136 @@
> [...]
> +	"remote": $(json_escape "$remote"),
> +	"channel": $(json_escape "$channel"),
> +EOF
> +if [ -n "$change" ]; then cat <<EOF
> +	"change": "$change",
> +EOF
> +elif [ -n "$state" ]; then cat <<EOF
> +	"state": "$state",

Also `json_escape`?
