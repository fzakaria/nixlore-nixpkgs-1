From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Tue, 28 Nov 2023 01:09:54 +0000
Message-ID: <269356.rc1406957142@nixpkgs.nixlore.dev>
In-Reply-To: <269356.patch.80472e375406@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.patch.80472e375406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1406957142
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -205,7 +205,9 @@ in rec {
>    coqPackages_8_16 = mkCoqPackages coq_8_16 // { recurseForRelease = false; };
>    coqPackages_8_17 = mkCoqPackages coq_8_17 // { recurseForRelease = false; };
>    coqPackages_8_18 = mkCoqPackages coq_8_18 // { recurseForRelease = false; };
> -  coqPackages = recurseIntoAttrs coqPackages_8_18 // { recurseForRelease = true; };
> +  coqPackages =
> +    let cp = recurseIntoAttrs coqPackages_8_18;
> +    in cp // { coqPackages = cp.coqPackages // { recurseForRelease = false; }; } // { recurseForRelease = true; };

Also in the wrong commit.
