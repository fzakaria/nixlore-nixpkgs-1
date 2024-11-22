From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: Build as a standalone without Python
Date: Fri, 22 Nov 2024 17:07:37 +0000
Message-ID: <357113.c2494302491@nixpkgs.nixlore.dev>
In-Reply-To: <357113@nixpkgs.nixlore.dev>
References: <357113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357113#issuecomment-2494302491
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to strip off the propagation, you can do so in your nix-shell:
```
let
  pkgs = import <nixpkgs> {};
  ruff = pkgs.runCommandNoCC "ruff" {} ''
    mkdir -p $out/bin
    ln -s ${pkgs.ruff}/bin/ruff $out/bin
  '';
  uv = pkgs.runCommandNoCC "uv" {} ''
    mkdir -p $out/bin
    ln -s ${pkgs.uv}/bin/uv $out/bin
  '';
in
  pkgs.mkShell {
    buildInputs = [ ruff uv ];
}
```
