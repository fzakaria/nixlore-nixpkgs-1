From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Tue, 30 Jan 2024 02:25:22 +0000
Message-ID: <282184.c1915948064@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1915948064
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another approach, IMHO a little easier but totally up to you:
```
$ cd /path/to/your/nixpkgs
$ NIX_PATH=.. nix-shell -p python3XX python3XXPackages.jax "python3XXPackages.jaxlib-bin.override { cudaSupport = true; cudaPackagesGoogle = cudaPackages_XX; }"
```
Then you can run this for `python39`, `python310`, etc and `cudaPackages_11` and `cudaPackages_12`.

That way you can run/test locally without committing changes.
