From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uriparser: build from source repository, not from release tarball
Date: Tue, 08 Jul 2025 02:12:50 +0000
Message-ID: <423126.rc2191334065@nixpkgs.nixlore.dev>
In-Reply-To: <423126.patch.f20b56066639@nixpkgs.nixlore.dev>
References: <423126@nixpkgs.nixlore.dev> <423126.patch.f20b56066639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423126#discussion_r2191334065
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/uriparser/package.nix b/pkgs/by-name/ur/uriparser/package.nix
> @@ -1,32 +1,33 @@
> [...]
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "uriparser";
>    version = "0.9.8";
>  
> -  # Release tarball differs from source tarball

By the time this was added, cmake wasn't in place, so this may depend on some generated makefiles. I think this is the reason why we used release tarball instead. See https://github.com/nixos/nixpkgs/commit/abfd2143e42d12da06ce01225801100ec8036581
