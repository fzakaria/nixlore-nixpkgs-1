From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] pkgs/top-level/release-outpaths-parallel.nix 5x faster eval checks
Date: Sun, 03 Dec 2023 12:52:31 +0000
Message-ID: <269403.rc1413073677@nixpkgs.nixlore.dev>
In-Reply-To: <269403.rc1413035288@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev> <269403.rc1413035288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403#discussion_r1413073677
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-outpaths-parallel.nix b/pkgs/top-level/release-outpaths-parallel.nix
> @@ -0,0 +1,56 @@
> +/*
> +Invocation:
> +
> +
> +Invocation; note that the number of processes spawned is four times
> +the number of cores -- this helps in two ways:
> +
> +1. Keeping cores busy while I/O operations are in flight

Calculating outpaths means calculating drvpaths, which will always read from the store and may write to the store if `--read-only-mode` is not used.  Note that my [other PR](https://github.com/NixOS/nixpkgs/pull/269356#pullrequestreview-1761164046), which *only calculates attrpaths* is not I/O bound at all and hardly touches the disk.

I observe about 50% of the CPU time being spent in kernelspace during these runs.  This is probably the result of enormous quantities of tiny, inefficient blocking I/O operations (like `open()` and `close()`) rather than I/O bandwidth limitations.

The degree of I/O boundedness may be exaggerated by my particular setup:  The machine from which I launch builds has *two* Nix stores: a fast 3TB nvme `/nix/store` and a huge raid-0 spinning-rust secondary store (which is a `trusted-substituter`).  I never run GC on the spinning-rust store.  I quite frequently `nix copy --all --to file:///spinning-rust-store && nix-store --gc`, which means the next full-release-eval after that is likely to need to access the spinning-rust store.

I want to switch to a single store using bcachefs with the spinning rust as the background target and the nvme as metadata/promote/cache, but I'm still testing it out on less critical applications.  The erasure coding is definitely as not-ready-yet as they say :frowning_face:
