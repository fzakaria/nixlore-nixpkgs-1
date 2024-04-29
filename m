From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsForCross: add a way to create custom cross system package set
Date: Mon, 29 Apr 2024 15:49:07 +0000
Message-ID: <306625.c2083085902@nixpkgs.nixlore.dev>
In-Reply-To: <306625@nixpkgs.nixlore.dev>
References: <306625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306625#issuecomment-2083085902
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You don't need to import Nixpkgs twice like in your example. Just import it once for cross, and use `pkgsBuildBuild` for native things.

I am using flakes, I have it already imported technically :wink: . This is also an example from overlay that builds firmware for embedded device alongside other tools, and thus, having a native package set with neighboring for different architectures as needed is a better pattern for this.

Edit: Just an extended explanation of what I am doing: I have a tool that flashes firmware to MCUs from a small Linux-powered board. We build firmware on amd64 to be reproducible as much as possible; thus, I have a package that targets armv7hl but compiles on amd64 and uses an image built for armv7e or riscv that is built on amd64 as well. Thus, the build platform is the same, but I have two or even three cross-platforms. The best option would be to have the option just to create a package set for a cross-build based on some existing package set, and thus, I could have armv7 and riscv based on the same amd64 set, but I am unaware that there is such a way. The approach with using `pkgsCross` (and what I suggest here as an extension) is the next best thing that works but eats memory because the build package set is initialized three times if I understand it correctly. This is all technically unrelated to this PR. It is more in reaction to the suggestion that I should use `pkgsBuildBuild` instead.
