From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmus: 2.10.0-unstable-2023-11-05 -> 2.11.0, add sndioSupport feature flag
Date: Sun, 02 Jun 2024 20:57:30 +0000
Message-ID: <299621.rc1623651707@nixpkgs.nixlore.dev>
In-Reply-To: <299621.rc1623481085@nixpkgs.nixlore.dev>
References: <299621@nixpkgs.nixlore.dev> <299621.rc1623481085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299621#discussion_r1623651707
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30109,7 +30109,7 @@ with pkgs;
>  
>    cmctl = callPackage ../applications/networking/cluster/cmctl { };
>  
> -  cmus = callPackage ../applications/audio/cmus {
> +  cmus = callPackage ../by-name/cm/cmus/package.nix {

[pkgs/by-name/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#changing-implicit-attribute-defaults) allows use of this pattern when attribute arguments are changed. I think this is required for Darwin libraries.
