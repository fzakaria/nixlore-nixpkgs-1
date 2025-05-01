From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Thu, 01 May 2025 20:20:46 +0000
Message-ID: <402112.c2845686213@nixpkgs.nixlore.dev>
In-Reply-To: <402112@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#issuecomment-2845686213
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bonusplay I think you'll need something more like this:

```
{
  inputs = {
    #nixpkgs.url = "github:scd31/nixpkgs/add-comfyui";
    nixpkgs.url = "path:/home/stephen/src/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils?ref=main";
  };

  outputs =
    inputs:
    inputs.flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import inputs.nixpkgs { inherit system; config.cudaSupport = true; config.allowUnfree = true; };
      in
        {
          devShells.default = pkgs.mkShell {
            packages = (
              with pkgs;
              [
	        (python3.withPackages(ps: [ps.torch]))
		comfyui
              ]
            );
          };
        }
    );
}
```

Otherwise it will compile for CPU only and you'll need to run with `comfyui --cpu`
