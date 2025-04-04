From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROCmPackages.hipfort : hipconfig not found
Date: Fri, 04 Apr 2025 03:32:21 +0000
Message-ID: <388548.c2777478157@nixpkgs.nixlore.dev>
In-Reply-To: <388548@nixpkgs.nixlore.dev>
References: <388548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388548#issuecomment-2777478157
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting the ROCM_PATH env var to that rocm-combined derivation might make it work.

Installing compilers systemwide is usually not a good idea with Nix, I'd generally recommend using a dev shell instead. Either way, setting ROCM_PATH systemwide or in a specific nix dev shell should fix that error.

It'd be best if it works without setting an extra env var, we can probably add it in a wrapper for hipfc if it's unset.
