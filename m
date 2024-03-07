From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo,rustc: 1.75.0 -> 1.76.0
Date: Thu, 07 Mar 2024 12:00:13 +0000
Message-ID: <289940.c1983362643@nixpkgs.nixlore.dev>
In-Reply-To: <289940@nixpkgs.nixlore.dev>
References: <289940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289940#issuecomment-1983362643
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not.

This happened because [`Result::inspect_err` became stable in this release](https://doc.rust-lang.org/stable/std/result/enum.Result.html#method.inspect_err), which [`dim` defines their own version of](https://github.com/Dusk-Labs/dim/blob/3ccb4ab05fc1d7dbd4ebbba9ff2de0ecc9139b27/dim-core/src/inspect.rs#L2), despite [being warned against it](https://github.com/Dusk-Labs/dim/blob/3ccb4ab05fc1d7dbd4ebbba9ff2de0ecc9139b27/dim-core/src/scanner/movie.rs#L1).

The new version of rustc is saying "oh, you're using the new standard `Result::inspect_err`, so your custom version of it is unused," thus it warns against that. But because the project is set to [fail to compile on warnings](https://github.com/Dusk-Labs/dim/blob/3ccb4ab05fc1d7dbd4ebbba9ff2de0ecc9139b27/dim-core/src/lib.rs#L22), it blows up when using any rustc version past 1.76.0.
