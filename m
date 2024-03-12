From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add `mingw` support
Date: Tue, 12 Mar 2024 18:08:25 +0000
Message-ID: <295344.c1992263658@nixpkgs.nixlore.dev>
In-Reply-To: <295344@nixpkgs.nixlore.dev>
References: <295344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295344#issuecomment-1992263658
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin I think there is a bug on how dependencies get copied with mingwW64 builds.
```
nix build "github:nixos/nixpkgs/master#pkgs.pkgsCross.mingw32.xvidcore"

ls result/lib/
libgcc_s_sjlj-1.dll  libmcfgthread-1.dll  xvidcore.dll
```

```
nix build "github:nixos/nixpkgs/master#pkgs.pkgsCross.mingwW64.xvidcore"

ls result/lib/
xvidcore.dll
```

I believe the missing dlls is what is causing ffmpeg to fail for mingwW64 but succeed for mingw32.
