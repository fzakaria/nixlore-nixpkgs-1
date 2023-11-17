From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openai-triton-llvm: fix aarch64 and cross-compilation
Date: Fri, 17 Nov 2023 01:51:02 +0000
Message-ID: <267209.c1815621108@nixpkgs.nixlore.dev>
In-Reply-To: <267209@nixpkgs.nixlore.dev>
References: <267209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267209#issuecomment-1815621108
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did ofborg tried to merge master before build?

```
$ nix-info -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.0.0, macOS 14.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.1`
 - channels(azuwis): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
$ nix build github:Madouura/nixpkgs/pr/triton-llvm#python311Packages.torch --print-out-paths
/nix/store/rjil2kzg3jz0vqywbf8mlm7v4v2bmfw8-python3.11-torch-2.0.1
$ nix derivation show /nix/store/rjil2kzg3jz0vqywbf8mlm7v4v2bmfw8-python3.11-torch-2.0.1 | head -n 3
{
  "/nix/store/nqb2hfsn9vd06x3nhjgyqky0gsch99ck-python3.11-torch-2.0.1.drv": {
    "args": [
```

But https://github.com/NixOS/nixpkgs/pull/267209/checks?check_run_id=18767769137 shows it tried to build /nix/store/wy6alr3i3883c43ir6n20w0x7112j0n9-python3.11-torch-2.0.1.drv
