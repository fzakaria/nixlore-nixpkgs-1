From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] config.rocmSupport: init option
Date: Tue, 14 Nov 2023 02:04:54 +0000
Message-ID: <267334.c1809425423@nixpkgs.nixlore.dev>
In-Reply-To: <267334@nixpkgs.nixlore.dev>
References: <267334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267334#issuecomment-1809425423
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We'll also be needing an analogue of `config.cudaCapabilities`, from which we could populate e.g. `gpuTargets` in `torch` whenever `rocmSupport` is `true`.

We could probably move ``rocmPackages.clr.passthru.gpuTargets`` to it's own ``.nix`` file like ``cudaPackages`` does.
So we'd have ``rocmPackages_5.rocmCapabilities``, or we could just keep it as ``rocmPackages_5.gpuTargets``.
We could also place it [here](https://github.com/Madouura/nixpkgs/blob/5b347f1fcebcb522b056d9ab9f7c023cc3bfa48a/pkgs/development/rocm-modules/5/utilities.nix) in this very in-dev upcoming PR.
