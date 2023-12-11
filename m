From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: gate NCCL with cudaSupport
Date: Mon, 11 Dec 2023 19:00:54 +0000
Message-ID: <273594.r1775970928@nixpkgs.nixlore.dev>
In-Reply-To: <273594@nixpkgs.nixlore.dev>
References: <273594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273594#pullrequestreview-1775970928
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't think we have to wait for nixpkgs-review to merge this:

```bash
❯ nix eval github:ConnorBaker/nixpkgs/fix/pytorch-fix-gate-nccl-with-cudaSupport#legacyPackages.x86_64-darwin.python3Packages.torch.outPath
"/nix/store/qwsayvz14v0x7f06g2hmd6hsdssfgbrz-python3.11-torch-2.1.1"
❯ nix eval github:ConnorBaker/nixpkgs/fix/pytorch-fix-gate-nccl-with-cudaSupport#legacyPackages.aarch64-darwin.python3Packages.torch.outPath
"/nix/store/9g147agjr26wdc2g1a6b1c1477vz5qy0-python3.11-torch-2.1.1"
```

Obviously the deeper issues with `cudaPackages` evaluation would still have to be diagnosed and addressed

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
