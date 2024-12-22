From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vendor-reset: fix build on Linux 6.12
Date: Sun, 22 Dec 2024 23:08:36 +0000
Message-ID: <367261.rc1895089003@nixpkgs.nixlore.dev>
In-Reply-To: <367261.rc1894954552@nixpkgs.nixlore.dev>
References: <367261@nixpkgs.nixlore.dev> <367261.rc1894954552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367261#discussion_r1895089003
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vendor-reset/default.nix b/pkgs/os-specific/linux/vendor-reset/default.nix
> @@ -17,6 +17,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-Klu2uysbF5tH7SqVl815DwR7W+Vx6PyVDDLwoMZiqBI=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-linux-6.12-build.patch";
> +      url = "https://github.com/gnif/vendor-reset/compare/084881c6e9e11bdadaf05798e669568848e698a3...54ffd6a012e7567b0288bc5fcc3678b545bd5aec.patch";

I did so and performed a force push (see 6f402f733481343c0bf4a0656a1110d027dfb5d4). Thanks for the feedback :)
