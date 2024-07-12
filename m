From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: generating completion/manual by running compiled program breaks cross compilation
Date: Fri, 12 Jul 2024 01:03:51 +0000
Message-ID: <308283.c2224236505@nixpkgs.nixlore.dev>
In-Reply-To: <308283@nixpkgs.nixlore.dev>
References: <308283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308283#issuecomment-2224236505
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a usermode qemu wrapper would fix more cases and is an established build practice; cmake provides the `CMAKE_CROSSCOMPILING_EMULATOR` option specifically so cmake builds can execute target machine binaries.

A minimal POC:
```nix
cross = legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform;
qemu = cross.buildPackages.qemu.override { nixosTestRunner = true; } # to ignore gui libs, could be even smaller.
qemuRun = "${qemu}/bin/qemu-${t.hostPlatform.qemuArch}";
qemuRunIf = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) qemuRun;
...
installShellCompletion --cmd gum --bash <(${qemuRunIf} $out/bin/gum completion bash)
```
