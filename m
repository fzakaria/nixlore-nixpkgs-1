From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Tue, 26 Mar 2024 07:58:40 +0000
Message-ID: <298048.rc1538735202@nixpkgs.nixlore.dev>
In-Reply-To: <298048.rc1538172696@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.rc1538172696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1538735202
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +let
> +  version = "7.1.0";
> +in
> +clangStdenv.mkDerivation {
> +  inherit version;
> +  pname = "limine";
> +  src = fetchurl {
> +    url = "https://github.com/limine-bootloader/limine/releases/download/v${version}/limine-${version}.tar.gz";

We don't use the Git source but the release tarball, as the source has a
`./bootstrap` script performing non-standard network access to download
resources (a custom Git submodule-like replacement). Packaging this in Nix
is very cumbersome compared to using the release tarball, where the
`./bootstrap` step was already executed, and we can `./configure` right away.
  

I added a comment to reflect that
