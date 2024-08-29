From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nesting: init at 0.3.0
Date: Thu, 29 Aug 2024 23:59:06 +0000
Message-ID: <338281.c2319493250@nixpkgs.nixlore.dev>
In-Reply-To: <338281@nixpkgs.nixlore.dev>
References: <338281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338281#issuecomment-2319493250
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin build is broken.

```shell
[nix-shell:~/workplace/nixpkgs]$ nix-build -A nesting
this derivation will be built:
  /nix/store/zxsgqfri89chpxkw6vafz6z7s9l0z34a-nesting-0.2.1.drv
building '/nix/store/zxsgqfri89chpxkw6vafz6z7s9l0z34a-nesting-0.2.1.drv'...
install: skipping file '/dev/fd/63', as it was replaced while being copied
Running phase: unpackPhase
install: skipping file '/dev/fd/63', as it was replaced while being copied
unpacking source archive /nix/store/365hh320g3ck900mvnb0zjd7jinkywp2-source
source root is source
Running phase: patchPhase
install: skipping file '/dev/fd/63', as it was replaced while being copied
Running phase: updateAutotoolsGnuConfigScriptsPhase
install: skipping file '/dev/fd/63', as it was replaced while being copied
Running phase: configurePhase
install: skipping file '/dev/fd/63', as it was replaced while being copied
Running phase: buildPhase
install: skipping file '/dev/fd/63', as it was replaced while being copied
Building subPackage ./cmd/nesting
package gitlab.com/gitlab-org/fleeting/nesting/cmd/nesting
        imports gitlab.com/gitlab-org/fleeting/nesting/cmd/nesting/serve
        imports gitlab.com/gitlab-org/fleeting/nesting/hypervisor/virtualizationframework
        imports github.com/Code-Hex/gvisor-vmnet
        imports gvisor.dev/gvisor/pkg/tcpip/adapters/gonet
        imports gvisor.dev/gvisor/pkg/tcpip/stack
        imports gvisor.dev/gvisor/pkg/sync/locking
        imports gvisor.dev/gvisor/pkg/gohacks: build constraints exclude all Go files in /private/tmp/nix-build-nesting-0.2.1.drv-0/source/vendor/gvisor.dev/gvisor/pkg/gohacks
Running phase: checkPhase
install: skipping file '/dev/fd/63', as it was replaced while being copied
package gitlab.com/gitlab-org/fleeting/nesting/cmd/nesting
        imports gitlab.com/gitlab-org/fleeting/nesting/cmd/nesting/serve
        imports gitlab.com/gitlab-org/fleeting/nesting/hypervisor/virtualizationframework
        imports github.com/Code-Hex/gvisor-vmnet
        imports gvisor.dev/gvisor/pkg/tcpip/adapters/gonet
        imports gvisor.dev/gvisor/pkg/tcpip/stack
        imports gvisor.dev/gvisor/pkg/sync/locking
        imports gvisor.dev/gvisor/pkg/gohacks: build constraints exclude all Go files in /private/tmp/nix-build-nesting-0.2.1.drv-0/source/vendor/gvisor.dev/gvisor/pkg/gohacks
Running phase: installPhase
install: skipping file '/dev/fd/63', as it was replaced while being copied
Running phase: fixupPhase
install: skipping file '/dev/fd/63', as it was replaced while being copied
checking for references to /private/tmp/nix-build-nesting-0.2.1.drv-0/ in /nix/store/xgqgmksvxyckm479mja1wl7ca96drl12-nesting-0.2.1...
patching script interpreter paths in /nix/store/xgqgmksvxyckm479mja1wl7ca96drl12-nesting-0.2.1
/nix/store/xgqgmksvxyckm479mja1wl7ca96drl12-nesting-0.2.1

[nix-shell:~/workplace/nixpkgs]$ tree /nix/store/xgqgmksvxyckm479mja1wl7ca96drl12-nesting-0.2.1
/nix/store/xgqgmksvxyckm479mja1wl7ca96drl12-nesting-0.2.1

0 directories, 0 files
```

Likely the same cause as this issue in colima: https://github.com/abiosoft/colima/issues/401

There was a subsequent commit after the v0.2.1 release which upgrades the gvisor version used by nesting.

https://gitlab.com/gitlab-org/fleeting/nesting/-/merge_requests/14/commits

Need to ask upstream to create a new release.
