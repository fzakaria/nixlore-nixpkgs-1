From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-fmm: fix build on Python 3.12+
Date: Sun, 26 May 2024 10:06:34 +0000
Message-ID: <314704.rc1615148476@nixpkgs.nixlore.dev>
In-Reply-To: <314704.patch.dfb4af7f3e1f@nixpkgs.nixlore.dev>
References: <314704@nixpkgs.nixlore.dev> <314704.patch.dfb4af7f3e1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314704#discussion_r1615148476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-fmm/default.nix b/pkgs/development/python-modules/scikit-fmm/default.nix
> @@ -1,22 +1,52 @@
> [...]
>  
> -  propagatedBuildInputs = [ numpy ];
> +  # TODO: Remove these patches after another stable release is made.
> +  # For now, these allow us to build with Python 3.12+ by switching to Meson
> +  # and off the deprecated distutils.
> +  patches = [
> +    (fetchpatch {
> +      name = "first try at Meson build";

Not sure if we should replace the spaces by dashes or if that is done automatically
