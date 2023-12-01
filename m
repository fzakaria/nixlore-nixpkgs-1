From: "jacob-swanson" <jacob-swanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman not working after upgrading to 23.11 (sd-bus not found)
Date: Fri, 01 Dec 2023 16:52:26 +0000
Message-ID: <271099.c1836453838@nixpkgs.nixlore.dev>
In-Reply-To: <271099@nixpkgs.nixlore.dev>
References: <271099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271099#issuecomment-1836453838
X-GitHub-Login: jacob-swanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this is a bug in crun v1.11 affecting nested containers. Upgrading to v1.12 fixes the issue.
containers/crun#1355

Relevant config (using `niv`):
```nix
nixpkgs2305 = import sources."nixpkgs-23.05" { };
nixpkgsUnstable = import sources."nixpkgs-unstable" { };
nixpkgs2311 = import sources."nixpkgs-23.11" {
  overlays = [ (final: prev: { crun = nixpkgsUnstable.crun; }) ];
};
```
