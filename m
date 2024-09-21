From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: add findcrypt extension
Date: Sat, 21 Sep 2024 18:33:20 +0000
Message-ID: <343256.c2365280451@nixpkgs.nixlore.dev>
In-Reply-To: <343256@nixpkgs.nixlore.dev>
References: <343256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343256#issuecomment-2365280451
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, running
```
$ nix run nixpkgs#nix-prefetch-github -- --nix antoniovazquezblanco GhidraFindcrypt --rev v3.0.1
let
  pkgs = import <nixpkgs> {};
in
  pkgs.fetchFromGitHub {
    owner = "antoniovazquezblanco";
    repo = "GhidraFindcrypt";
    rev = "06731313669c706fccf35fa8b9f9da5e79588bf0";
    hash = "sha256-/KA95NdoQFvR6XSGCHkX+ySKfftK84hJ8zjAvt0+O0o=";
  }
  ```
  shows that something weird is going on...

Update: managed to reproduce it on my end. I currently have this package build, but if I try to re-build it manually, then it fails with incorrect src hash. This would indicate, that repository contents changed from yesterday? Yet the `v3.0.1` is "supposed" to be unchanged for 3 months now...

I'll try to do some forensics on git repo to see if there may be force-push shenanigan going on. I wouldn't merge it until we figure out why the hash has changed.
