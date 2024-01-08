From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda-library-samples: Only enable on Linux, fix channel
Date: Mon, 08 Jan 2024 21:49:37 +0000
Message-ID: <279684.c1881875723@nixpkgs.nixlore.dev>
In-Reply-To: <279684@nixpkgs.nixlore.dev>
References: <279684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279684#issuecomment-1881875723
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The more cursed that the linked PR didn't even touch cuda-library-samples directly (must've relaxes some filters at the scope level?)

Yeah this was a pain to figure out. Apparently the files `pkgs/test/cuda/*/extension.nix` are being used to extend the `cudaPackages` set: https://github.com/NixOS/nixpkgs/blob/2c9008a9452ba947753c501d70bbe80e44187338/pkgs/top-level/cuda-packages.nix#L116-L117

This is not great, it violates implicit Nixpkgs boundary: `pkgs/test` should only contain files to test the entire package set, the package set should not depend on this.
