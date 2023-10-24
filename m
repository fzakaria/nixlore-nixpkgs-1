From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish error when ``programs.fish.vendor.config.enable = true``
Date: Tue, 24 Oct 2023 15:24:47 +0000
Message-ID: <261777.c1777478498@nixpkgs.nixlore.dev>
In-Reply-To: <261777@nixpkgs.nixlore.dev>
References: <261777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261777#issuecomment-1777478498
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can always apply the patch from the PR to fzf in your local config while we wait for hydra: (@pbek)
```nix
pkgs.fzf.overrideAttrs(_: prev: {
  patches = (prev.patches or [ ]) ++ [
    (pkgs.fetchpatch {
      name = "fzf-fix-fish-key-bindings.patch";
      url = "https://github.com/NixOS/nixpkgs/pull/261778.diff";
      hash = "sha256-DSdB9VxNuCS1j0hWkzUVM1jXLWAIcVWnMriPgs2YDJs=";
    })
  ];
})
```
