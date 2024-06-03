From: "pogoba" <pogoba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-uml: init at 0.5.1
Date: Mon, 03 Jun 2024 19:58:28 +0000
Message-ID: <304749.c2146011061@nixpkgs.nixlore.dev>
In-Reply-To: <304749@nixpkgs.nixlore.dev>
References: <304749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304749#issuecomment-2146011061
X-GitHub-Login: pogoba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pogobanane is it ok for you that I use your work on clang-uml for nix packaging in this pr here (https://github.com/bkryza/clang-uml/pull/273)
And should I use your wrapper, or is there a method to use the wrapper of clang directly in nixpkgs ?

We should merge this `clang-uml: init` first. Afterwards we can consider building a small, shared abstraction:

We already have that same wrapper here https://github.com/NixOS/nixpkgs/blob/0e2ddadf231ae164c333ac4d9e093c7ae21b970e/pkgs/development/tools/analysis/include-what-you-use/wrapper and here https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/clang-tools/wrapper. However for clang-uml-wrapped, we run the binary in a different way, so we can't copy paste them. We could move the `buildcpath()` function and exports into a common file that is sourced by the app-respective wrappers. I'm not sure where to put such a `lib-clang-wrapper.sh` though. There is no precedent of putting it into `nixpkgs/lib`. We could perhaps integrate it into the llvmPackages, but i dont think that is worth the hassle.
