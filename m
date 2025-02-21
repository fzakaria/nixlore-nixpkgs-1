From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azure-cli-extensions.azure-devops: Could not start dynamically linked executable: .../artifacttool
Date: Fri, 21 Feb 2025 14:44:04 +0000
Message-ID: <383961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383961
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am encountering a similar issue with the `artifacttool` binary (via the `az` `azure-devops` extension.) I can open a new issue if it's more appropriate; I figured this was an OK place since this issue is still open and adjacent. I'm not sure how to get around this, but from above it seems like I can make it work by finding a static binary and setting `use_binary_from_path`. Thanks!
> 
> ```
>  environment.systemPackages = with pkgs; [
>   (azure-cli.withExtensions [ azure-cli.extensions.azure-devops ])
> ];
> ```
> 
> ```
> $ az extension list
> [
>   {
>     "experimental": false,
>     "extensionType": "whl",
>     "name": "azure-devops",
>     "path": "/nix/store/6jy9239ddkydq9mmciyd78n61vvwd1px-azure-cli-extensions/azure-devops",
>     "preview": false,
>     "version": "1.0.0"
>   }
> ]
> 
> $ az artifacts universal download ...
> Downloading Universal Packages tooling (ArtifactTool_linux-x64_0.2.350): 0.80%
> ...
> Log line: Could not start dynamically linked executable: /home/jbiel/.azure/azuredevops/cli/tools/artifacttool/ArtifactTool_linux-x64_0.2.350/artifacttool
> 
> $ ldd /home/jbiel/.azure/azuredevops/cli/tools/artifacttool/ArtifactTool_linux-x64_0.2.350/artifacttool
>         linux-vdso.so.1 (0x00007fc4798f3000)
>         libpthread.so.0 => /nix/store/81mi7m3k3wsiz9rrrg636sx21psj20hc-glibc-2.40-66/lib/libpthread.so.0 (0x00007fc4798c4000)
>         libdl.so.2 => /nix/store/81mi7m3k3wsiz9rrrg636sx21psj20hc-glibc-2.40-66/lib/libdl.so.2 (0x00007fc4798bf000)
>         libstdc++.so.6 => not found
>         libm.so.6 => /nix/store/81mi7m3k3wsiz9rrrg636sx21psj20hc-glibc-2.40-66/lib/libm.so.6 (0x00007fc4797d6000)
>         libgcc_s.so.1 => /nix/store/v5h01qmqjbhj3ysrd1li9364fcnlap2k-xgcc-14-20241116-libgcc/lib/libgcc_s.so.1 (0x00007fc4797a8000)
>         libc.so.6 => /nix/store/81mi7m3k3wsiz9rrrg636sx21psj20hc-glibc-2.40-66/lib/libc.so.6 (0x00007fc479400000)
>         /lib64/ld-linux-x86-64.so.2 => /nix/store/81mi7m3k3wsiz9rrrg636sx21psj20hc-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007fc4798f5000)
> ```
> 
> Edit: I don't believe a config option `use_binary_from_path` exists for `artifacttool`. I worked around this by letting `az` download artifacttool, failing, then placing the following (super ugly) script in the place of the binary:
> 
> ```
> #!/bin/sh
> 
> SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
> DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1 LD_LIBRARY_PATH=$(nix path-info --extra-experimental-features nix-command --extra-experimental-features flakes nixpkgs#stdenv.cc.cc.lib)/lib:$LD_LIBRARY_PATH $SCRIPT_DIR/artifacttool-binary "$@"
> ``` 

 _Originally posted by @jbiel in [#279870](https://github.com/NixOS/nixpkgs/issues/279870#issuecomment-2664080733)_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383961
