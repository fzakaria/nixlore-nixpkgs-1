From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OVMF: add `passthru.mergedFirmware` parameter; xen: use the merged OVMF blob
Date: Thu, 23 Jan 2025 16:56:54 +0000
Message-ID: <373560.c2610418464@nixpkgs.nixlore.dev>
In-Reply-To: <373560@nixpkgs.nixlore.dev>
References: <373560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373560#issuecomment-2610418464
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a thought to move the `pkgs/build-support/xen` into `pkgs/by-name/xe/xen` in some way? They appear deeply connected.

I don't think we can, because we need the generic builder in order to build variants of Xen, like the one in #341429. We would need to have `callPackage ../../xe/xen/package.nix` in `qubes-vmm-xen`, or duplicate the entire builder.
