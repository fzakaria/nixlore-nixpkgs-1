From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quilt: enable strictDeps
Date: Fri, 29 Nov 2024 14:01:28 +0000
Message-ID: <359085.rc1863568644@nixpkgs.nixlore.dev>
In-Reply-To: <359085.rc1863561482@nixpkgs.nixlore.dev>
References: <359085@nixpkgs.nixlore.dev> <359085.rc1863561482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359085#discussion_r1863568644
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quilt/package.nix b/pkgs/by-name/qu/quilt/package.nix
> @@ -42,6 +42,14 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  strictDeps = true;
> +
> +  configureFlags = [
> +    # configure only looks in $PATH by default,
> +    # which does not include buildInputs if strictDeps is true
> +    "--with-perl=${lib.getExe perl}"
> +  ];

And even if it worked, the configure script would pick up the wrong Perl for the build platform.
