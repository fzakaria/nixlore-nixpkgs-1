From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyctl: 0.1.8 -> 0.1.119
Date: Fri, 10 Nov 2023 13:37:27 +0000
Message-ID: <266281.c1805738276@nixpkgs.nixlore.dev>
In-Reply-To: <266281@nixpkgs.nixlore.dev>
References: <266281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266281#issuecomment-1805738276
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thank you for you contribution.

One way to obtain the `vendorHash` is to set it to a fake hash, there is `lib.fakeHash` you can use as placeholder:
```diff
--- a/pkgs/development/web/flyctl/default.nix
+++ b/pkgs/development/web/flyctl/default.nix
@@ -11,5 +11,5 @@ buildGoModule rec {
   };
 
-  vendorHash = "sha256-+mCOSgRmvfAXHwtLup3vYhLY0zTtXIJeOtYD69B4/7o=";
+  vendorHash = lib.fakeHash;
 
   subPackages = [ "." ];
```
and when you try to build it, it complains with the correct hash:
```shell
$ nix-build -A flyctl
these 2 derivations will be built:
  /nix/store/j0bafwcxansr2y60pywcz81cjd722gff-flyctl-0.1.119-go-modules.drv
  /nix/store/nc7id4jd7pi3bj2fpdw81mdfzmi8jyca-flyctl-0.1.119.drv
building '/nix/store/j0bafwcxansr2y60pywcz81cjd722gff-flyctl-0.1.119-go-modules.drv'...
unpacking sources
...
go: downloading go.uber.org/atomic v1.9.0
buildPhase completed in 1 minutes 53 seconds
installing
error: hash mismatch in fixed-output derivation '/nix/store/j0bafwcxansr2y60pywcz81cjd722gff-flyctl-0.1.119-go-modules.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-21MJgOMsmXFJ7xRz83Pgx/R+/BxpXiGOzzxBY0a/r8M=
error: 1 dependencies of derivation '/nix/store/nc7id4jd7pi3bj2fpdw81mdfzmi8jyca-flyctl-0.1.119.drv' failed to build
```

Another alternative is to use [nix-update](https://github.com/Mic92/nix-update) which updates both hashes for you.

Jon Ringer made a tutorial explaining both methods https://www.youtube.com/watch?v=D_IZ2EfW_8U
