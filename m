From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update RoCM substitutions for tinygrad
Date: Mon, 23 Dec 2024 16:56:31 +0000
Message-ID: <367501.c2560026774@nixpkgs.nixlore.dev>
In-Reply-To: <367501@nixpkgs.nixlore.dev>
References: <367501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367501#issuecomment-2560026774
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At least I have this patched in [tinygrad-nix](https://github.com/wozeparrot/tinygrad-nix/blob/main/tinygrad.nix#L71).

Thanks @wozeparrot, I added patches for compiler_hip.py too...   was able to get through testing (ran over SSH maybe that's why).

cd into the nix/store/tinygrad directory and ran some checks
```
# find any /opt/rocm references; still a couple but they're commments
rg "/opt/rocm" * 
# check that all replaced instances actually match an existing file
for f in $(grep -roE "/nix/store/[^'\" ]*" * 2>/dev/null | cut -d: -f2); do [ ! -e ${f} ] && echo $f is not found; done
```
