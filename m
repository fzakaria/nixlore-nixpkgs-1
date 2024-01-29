From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuradio3_{9,8}: fix build
Date: Mon, 29 Jan 2024 14:10:18 +0000
Message-ID: <284481.rc1469647720@nixpkgs.nixlore.dev>
In-Reply-To: <284481.rc1469322412@nixpkgs.nixlore.dev>
References: <284481@nixpkgs.nixlore.dev> <284481.rc1469322412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284481#discussion_r1469647720
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31666,12 +31666,13 @@ with pkgs;
>        };
>      };
>    };
> -  gnuradio3_8 = disable-warnings-if-gcc13 (callPackage ../applications/radio/gnuradio/wrapper.nix {

> Interesting, it failed in my local test [gist.github.com/chuangzhu/658ab70024fea247959c5f00aa914fee](https://gist.github.com/chuangzhu/658ab70024fea247959c5f00aa914fee)

I was mistaken, sorry about that (confused GR3.9 and GR3.8)...

Even if I'll revert this to your version of the PR, I wonder how can we fix the Darwin build errors.. According to [this successful hydra build](
https://nydra.nixos.org/build/247654168), and it's nixpkgs revision, the Darwin build didn't fail there thanks to `disable-warnings-if-gcc13` (I also verified the default `gcc --version` is 13.2.0 there. I wonder, why did you use `stdenvAdapters.useLibsFrom`, and not simply `gcc12Stdenv`?
