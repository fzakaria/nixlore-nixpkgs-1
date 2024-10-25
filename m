From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinysparql: upstream patch to fix a test that is broken on some platforms
Date: Fri, 25 Oct 2024 11:11:25 +0000
Message-ID: <351146.rc1816493550@nixpkgs.nixlore.dev>
In-Reply-To: <351146.patch.d29d7043a7c3@nixpkgs.nixlore.dev>
References: <351146@nixpkgs.nixlore.dev> <351146.patch.d29d7043a7c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351146#discussion_r1816493550
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinysparql/package.nix b/pkgs/by-name/ti/tinysparql/package.nix
> @@ -106,13 +107,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    doCheck =
>      # https://gitlab.gnome.org/GNOME/tinysparql/-/issues/402
>      !stdenv.hostPlatform.isDarwin
>      # https://gitlab.gnome.org/GNOME/tinysparql/-/issues/398
> -    && !stdenv.hostPlatform.is32bit
> -    # https://gitlab.gnome.org/GNOME/tinysparql/-/issues/474
> -    && !stdenv.hostPlatform.isMusl;
> +    && !stdenv.hostPlatform.is32bit;

Both of these issues have been closed, I think we could just make this unconditionally true.
