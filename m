From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoAddDriverRunpathHook: init
Date: Thu, 21 Mar 2024 14:36:53 +0000
Message-ID: <297212.c2012469970@nixpkgs.nixlore.dev>
In-Reply-To: <297212@nixpkgs.nixlore.dev>
References: <297212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297212#issuecomment-2012469970
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the `nvidia-container-toolkit` package as an example of this working:

```
$ nix-build -A nvidia-container-toolkit
...
Sourcing fix-elf-files.sh
building '/nix/store/8kbr9c8qyq9s1lmzi7vsvi03i7qq8m7z-container-toolkit-container-toolkit-1.15.0-rc.3.drv'...
Sourcing auto-add-driver-runpath-hook
Using autoAddDriverRunpath
Sourcing fix-elf-files.sh
...
/nix/store/nq3ki1i7vzlb4w047hmild0skz1fxyn1-container-toolkit-container-toolkit-1.15.0-rc.3

$ objdump -x ./result/bin/toolkit | grep RUNPATH
  RUNPATH              /run/opengl-driver/lib:/nix/store/ksk3rnb0ljx8gngzk19jlmbjyvac4hw6-glibc-2.38-44/lib
```
