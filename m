From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix build in macOS sandbox
Date: Thu, 09 May 2024 20:21:40 +0000
Message-ID: <308830.c2103358924@nixpkgs.nixlore.dev>
In-Reply-To: <308830@nixpkgs.nixlore.dev>
References: <308830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308830#issuecomment-2103358924
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @flokli, actually yes, #308994. For example, with both PRs applied (e.g. [nixpkgs.nix file in tie-infra/dmatools](https://github.com/tie-infra/dmatools/blob/efbaae026cc5b1f0d4763546ca6ac49edfbb8ce5/nixpkgs.nix)), I can run `nix-build -A pkgsCross.gnu64.systemdLibs` on a `aarch64-darwin` macOS system with `sandbox = true` in Nix configuration.
> 
> Note that `openldap` seems to be broken when building on macOS, either also because of the sandbox or it’s just `staging`. I haven’t looked into that yet, perhaps will do once I encounter this issue on a somewhat more stable `nixos-unstable` branch. Either way, assuming that the dependency chain is fine (or substituted from a machine that realized derivations without sandbox), the PR should fix building systemd itself in macOS sandbox.

I tried `nix-build -A pkgsCross.gnu64.systemdLibs` on a aarch64 MacOS system with sandbox = true set and it does compile fine for me, even without this PR.

And even both PRs together don't fix the issue with `shadow` not available on the `hostPlatform` as mentioned above. So not quite sure what this PR is fixing, sorry.
