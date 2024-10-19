From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stp: 2.3.3 -> 2.3.4; fix tests; fix aarch64 compatibility; fix Python bindings; fix Darwin compatibility
Date: Sat, 19 Oct 2024 05:56:49 +0000
Message-ID: <348447.rc1807196069@nixpkgs.nixlore.dev>
In-Reply-To: <348447.rc1807178128@nixpkgs.nixlore.dev>
References: <348447@nixpkgs.nixlore.dev> <348447.rc1807178128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348447#discussion_r1807196069
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/stp/default.nix b/pkgs/applications/science/logic/stp/default.nix
> @@ -36,30 +41,62 @@ stdenv.mkDerivation rec {
> [...]
> +      fi
> +    done
> +
> +    # Remove empty pkgconfig folders.
> +    find $out/ -type d -name pkgconfig -print | while read -r dir; do
> +      if [ -z "$(ls -A "$dir")" ]; then
> +        echo "Cleaning up empty pkgconfig directory at $dir" >&2
> +        rm -rf "$dir"

Didn't know about -empty, good call.
