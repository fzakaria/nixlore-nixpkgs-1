From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] pkgs/top-level/release-outpaths-parallel.nix 5x faster eval checks
Date: Sun, 03 Dec 2023 09:37:43 +0000
Message-ID: <269403.rc1413035288@nixpkgs.nixlore.dev>
In-Reply-To: <269403.patch.857dbcda0229@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev> <269403.patch.857dbcda0229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403#discussion_r1413035288
X-GitHub-Login: Mic92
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

Interesting so far I have not seen nix evaluation to be significantly I/O bound.
