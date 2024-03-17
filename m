From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 13:14:49 +0000
Message-ID: <296581.rc1527506182@nixpkgs.nixlore.dev>
In-Reply-To: <296581.patch.62b21b906252@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.patch.62b21b906252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527506182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rhash/dont-fail-ln.patch b/pkgs/tools/security/rhash/dont-fail-ln.patch
> @@ -0,0 +1,8 @@
> +--- a/librhash/Makefile
> ++++ b/librhash/Makefile
> +@@ -32,1 +32,1 @@
> +-	  ln -s $(LIBRHASH_SHARED) $(LIBDIR)/$(LIBRHASH_SO_MAJ)
> ++	  ln -s $(LIBRHASH_SHARED) $(LIBDIR)/$(LIBRHASH_SO_MAJ) || true

I am not sure if that is so nice on all other platforms.
