From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: update owner; change from rev to tag
Date: Sun, 29 Dec 2024 04:17:28 +0000
Message-ID: <368985.r2524879255@nixpkgs.nixlore.dev>
In-Reply-To: <368985@nixpkgs.nixlore.dev>
References: <368985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368985#pullrequestreview-2524879255
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM -- verified hash unchanged
```
$ nix-build -E '(import ./. {}).fetchFromGitHub { owner = "jj-vcs"; repo = "jj"; tag = "v0.24.0"; }' 
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
this derivation will be built:
  /nix/store/94yy0vf6c5kqmlibpskxa1xwc89kkb9k-source.drv
building '/nix/store/94yy0vf6c5kqmlibpskxa1xwc89kkb9k-source.drv'...

trying https://github.com/jj-vcs/jj/archive/refs/tags/v0.24.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 1647k    0 1647k    0     0  2574k      0 --:--:-- --:--:-- --:--:-- 8984k
unpacking source archive /private/tmp/nix-build-source.drv-0/v0.24.0.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/94yy0vf6c5kqmlibpskxa1xwc89kkb9k-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-XsD4P2UygZFcnlV2o3E/hRRgsGjwKw1r9zniEeAk758=
```
and https://github.com/martinvonz/jj redirects

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
