From: "twesterhout" <twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide: 18.0.0 -> 19.0.0
Date: Wed, 22 Jan 2025 20:02:43 +0000
Message-ID: <375175.rc1925894072@nixpkgs.nixlore.dev>
In-Reply-To: <375175.rc1925830722@nixpkgs.nixlore.dev>
References: <375175@nixpkgs.nixlore.dev> <375175.rc1925830722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375175#discussion_r1925894072
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
> @@ -14,48 +15,81 @@
> [...]
> -  '';
> +  patches = [
> +    # The following two patches fix cmake/HalidePackageConfigHelpers.cmake to
> +    # support specifying an absolute library install path (which is what Nix
> +    # does when "lib" is included as a separate output)
> +    (fetchpatch2 {
> +      url = "https://github.com/halide/Halide/commit/ac2cd23951aff9ac3b765e51938f1e576f1f0ee9.diff";
> +      hash = "sha256-sjio0L/ujgWzKQwqnFy6AZQntfb9iYi8vhixoBRMx5Y=";

Ah thanks! I wondered why I got a hash mismatch error...
