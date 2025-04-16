From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: Remove use of apple_sdk framework stub paths
Date: Wed, 16 Apr 2025 04:26:38 +0000
Message-ID: <399040.c2808220026@nixpkgs.nixlore.dev>
In-Reply-To: <399040@nixpkgs.nixlore.dev>
References: <399040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399040#issuecomment-2808220026
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've manually checked these packages on aarch64-darwin. Results are as follows:

```
vengi-tools: broken since 24.05: https://hydra.nixos.org/build/260818375
cardpeek: broken since 24.11: https://hydra.nixos.org/build/278953995
gildas: builds
nextpnr: broken in staging-next: https://hydra.nixos.org/build/294373417
odin: builds
opensc: builds
bullet: builds
bullet-roboschool: broken in 24.05: https://hydra.nixos.org/build/260816205
libsamplerate: builds
netcdffortran: builds
jaxlib: not utilized since the switch to -bin
pyscard: builds
bazel-test-cpp: passes
xorg.xorgserver: broken in staging-next: https://hydra.nixos.org/build/294644953 (dependency issue)
```

I've also checked for those already broken packages that failures are similar to what can be seen on hydra. So I hope this doesn't break anything that wasn't broken before.

OpenSC can be cleaned up because it detects the right path for PSCS if configure option is not passed:

```
opensc> PC/SC default provider:  /System/Library/Frameworks/PCSC.framework/PCSC
opensc> PKCS11 default provider: /nix/store/2mph7dm80lksszb10gf4mank6yp73zfp-opensc-0.26.1/lib/opensc-pkcs11.so
opensc> PKCS11 onepin provider:  /nix/store/2mph7dm80lksszb10gf4mank6yp73zfp-opensc-0.26.1/lib/onepin-opensc-pkcs11.so
```

bullet can be cleaned up more, need to remove patchPhase sections that tried to work around old SDK.
