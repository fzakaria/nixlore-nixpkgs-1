From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.9.1 -> 3.9.2
Date: Sat, 31 Aug 2024 07:46:19 +0000
Message-ID: <335158.c2322817936@nixpkgs.nixlore.dev>
In-Reply-To: <335158@nixpkgs.nixlore.dev>
References: <335158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335158#issuecomment-2322817936
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey sorry for a potentially newbie question. When trying to use gdalMinimal after this commit ([fc16df8](https://github.com/NixOS/nixpkgs/commit/fc16df80de5332d8cc3d6a9ebd1cfffb772358f7)) nix-shell does not download the cache and builds the package from the ground up. I know that usually it takes some time for cache to populate but it's been 2 weeks and I wonder what's up. Is everything okay with the hydra builds (linux aarch64)? I couldn't find anything obvious.

Which nixpkgs branch do you use ? 

Unfortunately, gdalMinimal build is [failing](https://hydra.nixos.org/job/nixpkgs/trunk/gdalMinimal.x86_64-linux/all) from time to time because of flaky tests - this means that it is not cached. We are trying [identify and disable](https://github.com/NixOS/nixpkgs/pull/327323) problematic tests.
