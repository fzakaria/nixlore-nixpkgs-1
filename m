From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sitespeed-io: 34.0.1 -> 37.3.2
Date: Sun, 06 Apr 2025 22:07:59 +0000
Message-ID: <396648.rc2030284750@nixpkgs.nixlore.dev>
In-Reply-To: <396648.patch.a92d4ccd5bcc@nixpkgs.nixlore.dev>
References: <396648@nixpkgs.nixlore.dev> <396648.patch.a92d4ccd5bcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396648#discussion_r2030284750
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sitespeed-io/package.nix b/pkgs/by-name/si/sitespeed-io/package.nix
> @@ -46,9 +44,13 @@ buildNpmPackage rec {
>    GECKODRIVER_SKIP_DOWNLOAD = true;
>    EDGEDRIVER_SKIP_DOWNLOAD = true;
>  
> +  buildInputs = [
> +    systemdLibs

I added this, since without it the build failed, complaining about `libudev.h` missing. I'm unsure whether this is the correct way to do this.
