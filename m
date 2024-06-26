From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `torch.compile` fails because it does not find `ldconfig -p`
Date: Wed, 26 Jun 2024 13:45:11 +0000
Message-ID: <320854.c2191745371@nixpkgs.nixlore.dev>
In-Reply-To: <320854@nixpkgs.nixlore.dev>
References: <320854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320854#issuecomment-2191745371
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SomeoneSerge, I tested the PR you mentioned and it's surely a step in the right direction! I don't get the `ldconfig -p` related errors anymore.

I get this now, which is technically a different problem but still related to `torch.compile` (I didn't have much luck googling for it):
```
  File "/nix/store/r42c89mj865p7vjb62jnknxi9bsqlr47-python3-3.11.9-env/lib/python3.11/site-packages/torch/utils/_triton.py", line 37, in triton_backend_hash
    from triton.common.backend import get_backend, get_cuda_version_key
torch._dynamo.exc.BackendCompilerFailed: backend='inductor' raised:

ImportError: cannot import name 'get_cuda_version_key' from 'triton.common.backend' (/nix/store/r42c89mj865p7vjb62jnknxi9bsqlr47-python3-3.11.9-env/lib/python3.11/site-packages/triton/common/backend.py)
```
Do you know where this could stem from?

For the curious, here's the flake I used to test the PR:
```nix
{
  description = "Check SomeoneSerge's ldconfig -p fix";

  inputs.nixpkgs.url = "github:SomeoneSerge/nixpkgs/530d5769d57e88bde975c5fefb9ecfcddba89742";

  outputs =
    { self, nixpkgs }:
    let
      pkgs = import nixpkgs {
        system = "x86_64-linux";
        config.allowUnfree = true;
      };
    in
    {
      devShell.x86_64-linux =
        with pkgs;
        (mkShell.override { stdenv = gcc11Stdenv; }) {
          venvDir = "./.venv";
          buildInputs = [
            (pkgs.python3.withPackages (
              ps: with ps; [
                torch-bin
                openai-triton-bin
              ]
            ))
            pkgs.virtualenv
            pkgs.python3Packages.venvShellHook
          ];
          postVenvCreation = ''
            unset SOURCE_DATE_EPOCH
          '';
        };
    };
}
```
