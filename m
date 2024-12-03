From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] testers.hasPkgConfigModules: Shorten derivation name
Date: Tue, 03 Dec 2024 20:06:01 +0000
Message-ID: <361479.rc1868298747@nixpkgs.nixlore.dev>
In-Reply-To: <361479.patch.6eaa9ec8301a@nixpkgs.nixlore.dev>
References: <361479@nixpkgs.nixlore.dev> <361479.patch.6eaa9ec8301a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361479#discussion_r1868298747
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
> @@ -1,10 +1,20 @@
> [...]
>  { lib, runCommand, pkg-config }:
>  
> +let
> +  genTestName = moduleNames:
> +    # An overly long name made the progress bar weird and distraction, and same
> +    # for the build log prefix.
> +    if lib.length moduleNames > 1 then
> +      "modules"

I guess in this case at least add `package.pname` in there so it's possible to figure out where a failure comes from.
