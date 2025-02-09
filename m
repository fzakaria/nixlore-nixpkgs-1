From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wcslib: refactor and fix noBrokenSymlinks
Date: Sun, 09 Feb 2025 17:07:20 +0000
Message-ID: <380492.rc1948150876@nixpkgs.nixlore.dev>
In-Reply-To: <380492.patch.914f4e549a2a@nixpkgs.nixlore.dev>
References: <380492@nixpkgs.nixlore.dev> <380492.patch.914f4e549a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380492#discussion_r1948150876
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wc/wcslib/package.nix b/pkgs/by-name/wc/wcslib/package.nix
> @@ -23,16 +23,23 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  meta = with lib; {
> +  # DOCDIR is set to the path $out/share/doc/wcslib, and DOCLINK points
> +  # to the same location.
> +  # `$(LN_S) $(notdir $(DOCDIR)) $(DOCLINK)` effectively running:
> +  # `ln -s wcslib $out/share/doc/wcslib`
> +  # This produces a broken link because the target location already exists
> +  dontCheckForBrokenSymlinks = true;

With this explanation, it seems like what you had previously is better: I understand why removing the broken symlink is the right thing to do, as that symlink was never intended to be created by the (broken) Makefile that way.

We should also create an issue upstream about it?
