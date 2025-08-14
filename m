From: "iofq" <iofq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_nvim-treesitter_`master`_branch_=E2=86=92_`?= =?utf-8?q?main=3F`_branch?=
Date: Thu, 14 Aug 2025 03:13:04 +0000
Message-ID: <415438.c3186621192@nixpkgs.nixlore.dev>
In-Reply-To: <415438@nixpkgs.nixlore.dev>
References: <415438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415438#issuecomment-3186621192
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if anyone would like to adopt the `main` branch, it can be done by adding nvim-treesitter main branch to flake inputs:
```nix
inputs = {
  nvim-treesitter = {
    url = "github:nvim-treesitter/nvim-treesitter/main";
    flake = false;
  };
}
```

and using this overlay:


```nix
{ inputs, ... }:
final: prev:
{
  vimPlugins = prev.vimPlugins.extend (
    final': prev': {
      nvim-treesitter = prev'.nvim-treesitter.overrideAttrs (old: rec {
        src = inputs.nvim-treesitter;
        name = "${old.pname}-${src.rev}";
        postPatch = "";
        # ensure runtime queries get linked to RTP (:TSInstall does this too)
        buildPhase = "
          mkdir -p $out/queries
          cp -a $src/runtime/queries/* $out/queries
        ";
        nvimSkipModules = [ "nvim-treesitter._meta.parsers" ];
      });
    }
  );
}
```

The buildPhase part is a bit of a hack (ideally you'd only copy grammars defined using withPlugins), and I'm not sure what this master->main migration would look like on the nixpkgs side, so I'll leave this as-is for now.
