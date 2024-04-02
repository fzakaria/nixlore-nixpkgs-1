From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeClosure: add `paths` pre-instantiation filtering and sorting
Date: Tue, 02 Apr 2024 11:33:09 +0000
Message-ID: <300722.c2031770769@nixpkgs.nixlore.dev>
In-Reply-To: <300722@nixpkgs.nixlore.dev>
References: <300722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300722#issuecomment-2031770769
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Regarding the https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1527165574 about manual string interpolation, the paths will eventually go through string interpolation before
> 
> I guess the question I rather wanted to ask is (I'm not particularly familiar with lazy languages, this is probably very basic): does `sort` limit parallelism in any way? The worst case I imagine is when builds are scheduled e.g. two at a time and have to complete before `sort` decides which elements to compare next

AFAIK, evaluation is independent from realization (build) as long as "import from derivation" (IFD) is not used.

For example, if we would like to build `apptainer.tests.image-hello-cowsay`, Nix will first evaluate `apptainer.tests.image-hello-cowsay` and all its dependencies, including `apptainer`, `qemu`, and `writeClosure [ hello cowsay]` (which involves tde evaluation of `hello` and `cowsay`). Whenever the built-in function `derivation` is called (by `stdenv.mkDerivation`), a store derivation (`/nix/store/*.drv`) is instantaneously written to the Nix Store.

After all the evaluation is finished, Nix reads the store derivation of `apptainer.tests.image-hello-cowsay`, and resolve all its build-time closure, and starts to realize them.

The only read/write things evaluation can affect, when IFD is not involved, is
1. The instantiation of store derivations.
2. The built-in fetchers.
3. The built-in file writers.

Those are unfortunately done sequentially, as Nix evaluation doesn't seem to support paralellism. That's probably why built-in fetchers are not used often in Nixpkgs.
