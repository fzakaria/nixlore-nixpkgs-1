From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutterPackages.stable: 3.13.4 -> 3.13.8
Date: Sun, 22 Oct 2023 14:22:55 +0000
Message-ID: <262671.c1774108604@nixpkgs.nixlore.dev>
In-Reply-To: <262671@nixpkgs.nixlore.dev>
References: <262671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262671#issuecomment-1774108604
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hi @hacker1024
> 
> could You teach me, how did you update the packages/hashes?
> 
> My approach here #262749 was :
> 
>     1. replace all hashes with
> 
> 
> ```
> "sha256-aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa=";
> ```
> 
> https://github.com/NixOS/nixpkgs/pull/262749/files#diff-7f16818a7c0783083916ee68de783a4ae843bb37639dfdf044b9eb50b6d8fc92L89-R100
> 
>     2. run `nix-build -A pkgs.flutter --keep-going`
> 
> 
> it will disable `exit with error on hash mismatch`
> 
> then I will update sha256 by hand
> 
> P.S. cannot get hashes for non `x86_64-linux` platforms

@srghma

I use a Nix expression that builds a list of all the artifact derivations, along with `--max-jobs 1` and `--keep-going`. This results in a nice long build log with all the new hashes.

Once the hashes have been corrected and the derivations have been built, I can check for mistakes by building the source derivations with `--check`.

1. `nix-build -j1 -k -E 'with import ./. { }; let findDrvs = set: builtins.concatLists (map (value: if lib.isDerivation value then [ value ] else findDrvs value) (builtins.filter builtins.isAttrs (lib.flatten (builtins.attrValues set)))); in findDrvs flutter.engineArtifacts'`
2. Fix the hashes
3. `nix-build --check -k -E 'with import ./. { }; let findDrvs = set: builtins.concatLists (map (value: if lib.isDerivation value then [ value.src ] else findDrvs value) (builtins.filter builtins.isAttrs (lib.flatten (builtins.attrValues set)))); in findDrvs flutter.engineArtifacts'`

The android artifact expression does need tweaking beforehand, though - `stdenv.hostPlatform.uname` is used there to select appropriate artifacts for the host platform, so duplicate lines hardcoded for missing platforms need to be added. I had little availability when that change got added - had I noticed it, I would have brought it up in review. The rest of the artifact logic does not take the host platform into account, and pulls down everything.
