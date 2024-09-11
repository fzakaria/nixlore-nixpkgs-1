From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deterministic-uname: overridable platform
Date: Wed, 11 Sep 2024 20:51:34 +0000
Message-ID: <310385.rc1755589455@nixpkgs.nixlore.dev>
In-Reply-To: <310385.patch.b0e8337c3aed@nixpkgs.nixlore.dev>
References: <310385@nixpkgs.nixlore.dev> <310385.patch.b0e8337c3aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310385#discussion_r1755589455
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3692,6 +3692,8 @@ with pkgs;
>  
>    deterministic-uname = callPackage ../build-support/deterministic-uname { };
>  
> +  deterministic-host-uname = deterministic-uname.override { forPlatform = stdenv.hostPlatform; };

When this is added to `nativeBuildInputs` it'll just be the `buildPlatform` uname so it's kinda useless
```
$ nix run ".#pkgsCross.aarch64-multiplatform.buildPackages.deterministic-host-uname" -- -a
Linux nixpkgs unknown #1-NixOS Tue Jan 1 00:00:00 UTC 1980 x86_64 GNU/Linux
```

`stdenv.targetPlaform` would be more accurate for what people think they will get from this attr
