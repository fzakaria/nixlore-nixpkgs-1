From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-vkcapture: don't depend on ECM
Date: Wed, 16 Oct 2024 16:32:25 +0000
Message-ID: <349081.r2373058665@nixpkgs.nixlore.dev>
In-Reply-To: <349081@nixpkgs.nixlore.dev>
References: <349081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349081#pullrequestreview-2373058665
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, tested with:

```
nix-repl> vkcapture = pkgs.obs-studio-plugins.obs-vkcapture.override { extra-cmake-modules = pkgs.pkg-config; obs-vkcapture32 = pkgs.pkgsi686Linux.obs-studio-plugins.obs-vkcapture.override { extra-cmake-modules =
pkgs.pkgsi686Linux.pkg-config; }; }

nix-repl> :b vkcapture
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
