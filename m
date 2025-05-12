From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.opensfm: fix build, fixup, add maintainer pbsds
Date: Mon, 12 May 2025 14:54:28 +0000
Message-ID: <406414.rc2084871964@nixpkgs.nixlore.dev>
In-Reply-To: <406414.patch.95a230e3bb7f@nixpkgs.nixlore.dev>
References: <406414@nixpkgs.nixlore.dev> <406414.patch.95a230e3bb7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406414#discussion_r2084871964
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/0005-fix-numpy-2-test-failures.patch b/pkgs/development/python-modules/opensfm/0005-fix-numpy-2-test-failures.patch
> @@ -0,0 +1,239 @@
> [...]
> +--- a/opensfm/exif.py
> ++++ b/opensfm/exif.py
> +@@ -509,7 +509,7 @@ class EXIF:
> +                     )
> +                 )
> + 
> +-            if np.all(ypr) is not None:
> ++            if np.all(ypr != None):

God this is cursed. So this is `dtype("O")`? What is the status with upstreaming this?
