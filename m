From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.astroid-filterbanks: 0.4.0 -> 0.4.0-unstable-2024-12-02
Date: Mon, 06 Jan 2025 03:09:36 +0000
Message-ID: <371013.rc1903606497@nixpkgs.nixlore.dev>
In-Reply-To: <371013.rc1903534839@nixpkgs.nixlore.dev>
References: <371013@nixpkgs.nixlore.dev> <371013.rc1903534839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371013#discussion_r1903606497
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asteroid-filterbanks/default.nix b/pkgs/development/python-modules/asteroid-filterbanks/default.nix
> @@ -17,23 +18,26 @@
> [...]
>    };
>  
> -  # np.float is deprecated
> -  postPatch = ''
> -    substituteInPlace asteroid_filterbanks/multiphase_gammatone_fb.py \
> -      --replace-fail "np.float(" "float("
> -  '';
> +  patches = [

We reference over 2000 patches from GitHub in this repo. Why would this one suddenly break?
