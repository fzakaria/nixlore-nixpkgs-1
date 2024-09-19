From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: change various flags to allow x64 darwin to default to sdk 11.0 when ready
Date: Thu, 19 Sep 2024 20:57:22 +0000
Message-ID: <324155.c2362169835@nixpkgs.nixlore.dev>
In-Reply-To: <324155@nixpkgs.nixlore.dev>
References: <324155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324155#issuecomment-2362169835
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi,
> 
> in the [nix-ros-overlay](https://github.com/lopsided98/nix-ros-overlay/issues/484) project, we're experiencing the following eval failure:
> 
> ```
> error: opening file '/nix/store/l3amk5lsakpc93him5kry24kax23sn4h-source/pkgs/os-specific/darwin/apple-source-releases/xnu/headers-10.12-arm64.txt': No such file or directory
> ```
> 
> Can somebody here suggests what's wrong?

Somehow `stdenv.hostPlatform.darwinSdkVersion` is being set to 10.12 on aarch64-darwin. The oldest version supported by aarch64-darwin is 11.0, which is the current default in nixpkgs.

https://github.com/NixOS/nixpkgs/blob/8ce34b38ecba5be44fe665c6e779beadc1eae2d3/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix#L152
