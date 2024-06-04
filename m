From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/forgejo: refactor secrets, add `cfg.secrets`, forgejo: build `environment-to-ini`, nixos/tests/forgejo: test `cfg.secrets` using /metrics endpoint
Date: Tue, 04 Jun 2024 23:11:00 +0000
Message-ID: <312523.c2148559320@nixpkgs.nixlore.dev>
In-Reply-To: <312523@nixpkgs.nixlore.dev>
References: <312523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312523#issuecomment-2148559320
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to rebase for the `24.11` release note entry that was requested by @soopyc in https://github.com/NixOS/nixpkgs/pull/312523#issuecomment-2118855532.

3 pushes in total happened:

1. Rebase to the HEAD of `master` at the time (**force push**)
1. `nixos/rl-2405: add services.forgejo.secrets` (note how it says `2405` despite being for `2411`)
1. Commit message typo fixup (`nixos/rl-2405: add services.forgejo.secrets` -> `nixos/rl-241: add services.forgejo.secrets`) (**force push**)

Can be confirmed via `git range-diff` (I think):

~~~shell
# git range-diff 08bda672588b2d613f05311bd4f2e6e23065a3fe~3..08bda672588b2d613f05311bd4f2e6e23065a3fe ac20219508f680c45e118b99c5c0787ec9ef3651~4..ac20219508f680c45e118b99c5c0787ec9ef3651
1:  2c954f46946b ! 1:  ae8404ff5889 forgejo: build `environment-to-ini` for use in nixos/forgejo secret refactor
    @@ Commit message
      ## pkgs/by-name/fo/forgejo/package.nix ##
     @@ pkgs/by-name/fo/forgejo/package.nix: buildGoModule rec {
      
    -   vendorHash = "sha256-UcjaMi/4XYLdaJhi2j3UWqHqkpTbZBo6EwNXxdRIKLw=";
    +   vendorHash = "sha256-8qMpnGL5GXJuxOpxh9a1Bcxd7tVweUKwbun8UBxCfQA=";
      
     -  subPackages = [ "." ];
     +  subPackages = [ "." "contrib/environment-to-ini" ];
2:  1fd7607cdefb = 2:  694db856ed34 nixos/forgejo: refactor secrets, add `cfg.secrets`
3:  08bda672588b = 3:  fd58d2299bd1 nixos/tests/forgejo: test `cfg.secrets` using /metrics endpoint
-:  ------------ > 4:  ac20219508f6 nixos/rl-2411: add `services.forgejo.secrets`
~~~
