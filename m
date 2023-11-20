From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: declare darwin as badPlatform
Date: Mon, 20 Nov 2023 17:57:43 +0000
Message-ID: <268572.c1819550791@nixpkgs.nixlore.dev>
In-Reply-To: <268572@nixpkgs.nixlore.dev>
References: <268572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268572#issuecomment-1819550791
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Maybe I understood things wrong. I'm trying to fix these evaluation errors thrown by hydra:
https://hydra.nixos.org/jobset/nixpkgs/trunk#tabs-errors
```
in job ‘libmodulemd.x86_64-darwin’:
error:
       … while calling the 'deepSeq' builtin

         at /nix/store/0555ml133awcl3gyl5v0lh93hbp3nngh-source/lib/customisation.nix:288:7:

          287|     in if drv == null then null else
          288|       lib.deepSeq drv' drv';
             |       ^
          289|

       … while evaluating the attribute 'outPath'

         at /nix/store/0555ml133awcl3gyl5v0lh93hbp3nngh-source/lib/customisation.nix:277:13:

          276|           value = commonAttrs // {
          277|             outPath = output.outPath;
             |             ^
          278|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Failed to evaluate rpm-4.18.1: «unsupported»: is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-apple-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [ ]
```
