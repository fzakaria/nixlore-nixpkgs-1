From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Tue, 28 Nov 2023 00:59:35 +0000
Message-ID: <269356.rc1406951718@nixpkgs.nixlore.dev>
In-Reply-To: <269356.patch.d412d72d693d@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.patch.d412d72d693d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1406951718
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-outpaths.nix b/pkgs/top-level/release-outpaths.nix
> @@ -6,12 +6,16 @@
> [...]
> +, attrNamesOnly ? false
>  }:
>  let
>    lib = import (path + "/lib");
>    hydraJobs = import (path + "/pkgs/top-level/release.nix")
>      # Compromise: accuracy vs. resources needed for evaluation.
>      {
> +      inherit attrNamesOnly;

This commit already uses `attrNamesOnly` from `release.nix`. Order of this and the next commit should be flipped.
