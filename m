From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmlint: pull CheckFunc fix from upstream
Date: Sat, 11 Jan 2025 20:39:34 +0000
Message-ID: <371161.rc1912223920@nixpkgs.nixlore.dev>
In-Reply-To: <371161.rc1911929480@nixpkgs.nixlore.dev>
References: <371161@nixpkgs.nixlore.dev> <371161.rc1911929480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371161#discussion_r1912223920
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rmlint/default.nix b/pkgs/tools/misc/rmlint/default.nix
> @@ -36,6 +37,11 @@ stdenv.mkDerivation rec {
>    patches = [
>      # pass through NIX_* environment variables to scons.
>      ./scons-nix-env.patch
> +    # fix #664
> +    (fetchpatch {
> +      url = "https://github.com/sahib/rmlint/commit/f0ca57ec907f7199e3670038d60b4702d1e1d8e2.patch";
> +      hash = "sha256-Z1q7MdBxMEYtfYhfdjYIBZK64zEhvvd8V2S+Jvp0naw=";

It works now for me with the updated hash
