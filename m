From: "RobbieBuxton" <RobbieBuxton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: use cuda and blas properly
Date: Sun, 21 Jan 2024 13:02:59 +0000
Message-ID: <279927.c1902622635@nixpkgs.nixlore.dev>
In-Reply-To: <279927@nixpkgs.nixlore.dev>
References: <279927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279927#issuecomment-1902622635
X-GitHub-Login: RobbieBuxton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 279927 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.6" ]; cudaEnableForwardCompat = false; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package marked as broken and skipped:
> 14 packages failed to build:

I noticed this before also, for some reason when I run nixpkgs-review everything would fail to build whereas when I just used the new fix as an overlay in my test flake it was fine (I suspect I have a misunderstood something about how nixpkgs works). I'll have more of a look into this after I fix the ```python311Packages.face-recognition``` cuda issue.
