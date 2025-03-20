From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use pkgconf as our pkg-config implementation
Date: Thu, 20 Mar 2025 11:10:55 +0000
Message-ID: <334195.c2740012319@nixpkgs.nixlore.dev>
In-Reply-To: <334195@nixpkgs.nixlore.dev>
References: <334195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334195#issuecomment-2740012319
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The analysis seems right. To my understanding "standard" `pkg-config` just assumes that header declarations of a transitive dependency are automatically part of the direct dependencies API surface. This is essentially case (3) from your interpretation. I actually don't understand what kind of dependency relationship should be modeled with this, because when you include a header from another lib, it should absolutely be `Required` unconditionally. 

That all means `*.pc` files introduce false interface dependencies all over the place because their authors can only use `Requires.private` when they really need something for case (2).

The solution taken in nixpkgs is to change (3) into (2) and model the actually correct dependency graph with `propagated*Inputs` with the help of `cc-wrapper`. That way `-I` and `-isystem` flags are taken care of independent from `pkg-config`. Any other flags that show up in transitive `Cflags:` aren't covered by that, but in my impression that doesn't introduce a lot of problems.
