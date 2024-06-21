From: "2b" <2b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crash when a program uses openCL with AMD
Date: Fri, 21 Jun 2024 07:44:35 +0000
Message-ID: <305108.c2182192887@nixpkgs.nixlore.dev>
In-Reply-To: <305108@nixpkgs.nixlore.dev>
References: <305108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305108#issuecomment-2182192887
X-GitHub-Login: 2b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like there is an issue with the ROCM driver for Polaris cards. The problem can be reproduced with version 6.0.2, but not with 5.7.1.

You can test it as follows:
```sh
export OCL_ICD_VENDORS=$(nix-build '<nixpkgs>' --no-out-link -A rocmPackages_5.clr.icd)/etc/OpenCL/vendors/

nix-shell -p clinfo

clinfo
```
So workaround is to use ROCM v5 in your config:
```nix
hardware.opengl.extraPackages = with pkgs; [ rocmPackages_5.clr.icd ];
```
