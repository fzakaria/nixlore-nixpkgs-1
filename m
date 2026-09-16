From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: x86_64-linux builder for darwin is slow; no Rosetta
Date: Wed, 16 Sep 2026 01:03:16 +0000
Message-ID: <262941.c5690446586@nixpkgs.nixlore.dev>
In-Reply-To: <262941@nixpkgs.nixlore.dev>
References: <262941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262941#issuecomment-5690446586
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's `linux-builder-vz` now that uses Virtualization.framework and mounts Rosetta into the VM. There are some rough edges and issues with it, but overall our best bet is making `-vz` (or some other VZ.framework based - or Hypervisor.framework? - builder to work). I'll close the issue since the original `linux-builder-x86_64` can't use Rosetta because qemu doesn't use .frameworks.
