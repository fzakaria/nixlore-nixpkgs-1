From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Mon, 14 Oct 2024 18:29:32 +0000
Message-ID: <328247.rc1799932340@nixpkgs.nixlore.dev>
In-Reply-To: <328247.patch.e262792bf1b6@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev> <328247.patch.e262792bf1b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1799932340
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/0001-setup.py-introduce-TRITON_OFFLINE_BUILD.patch b/pkgs/development/python-modules/triton/0001-setup.py-introduce-TRITON_OFFLINE_BUILD.patch
> @@ -0,0 +1,64 @@
> [...]
> +                 shutil.rmtree(package_root_dir)
> +             os.makedirs(package_root_dir, exist_ok=True)
> +@@ -245,6 +265,8 @@ def get_thirdparty_packages(packages: list):
> +
> +
> + def download_and_copy(name, src_path, variable, version, url_func):
> ++    if is_offline_build():
> ++        return

I also only now realized that the way I implemented https://github.com/triton-lang/triton/pull/4414 this makes triton's setup.py simply ignore TRITON_PTXAS_PATH and friends: the default branch was to (download and) copy it into the wheel as package_data, but now we exit too early. Recovering the package_data branch I noticed that setuptools actually messes up the binary (e.g. DT_RUNPATHs were different) to the point that it segfaults at runtime, so instead of fixing this I added another substiteAll-based patch, grep for `@nixpkgsExtraBinaryPaths@`

This needs to be improved, and improvements need to be upstreamed, but right now our triton support is lagging toooooooooo far behind so I think merging these hacky bits is warranted...
