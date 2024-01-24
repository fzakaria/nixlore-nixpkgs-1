From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: mark broken for Darwin
Date: Wed, 24 Jan 2024 15:24:45 +0000
Message-ID: <283524.rc1465086341@nixpkgs.nixlore.dev>
In-Reply-To: <283524.patch.3bc1d27aa3f5@nixpkgs.nixlore.dev>
References: <283524@nixpkgs.nixlore.dev> <283524.patch.3bc1d27aa3f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283524#discussion_r1465086341
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -32,7 +32,8 @@
>  , libbgcode
>  , heatshrink
>  , catch2
> -, withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd, systemd
> +, withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
> +, systemd

I'd avoid adding changes unrelated to the PR you are doing. As this is a breakage PR, I'd only add the breakage. Because ideally that sort of change should be done in a refactor or upgrade of package. (To not mix different matters.) For example, reverting a breakage report, should not revert a refactor.
