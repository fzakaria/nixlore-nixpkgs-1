From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: allow wrapped emacs to execute itself again
Date: Fri, 06 Dec 2024 05:05:45 +0000
Message-ID: <361145.r2483663347@nixpkgs.nixlore.dev>
In-Reply-To: <361145@nixpkgs.nixlore.dev>
References: <361145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361145#pullrequestreview-2483663347
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One small problem: I cannot reproduce the `restart-emacs` issue.

My steps are as follows:
1. `nix build --include 'nixpkgs=flake:github:nixos/nixpkgs?rev=55d15ad12a74eb7d4646254e13638ad0c4128776' --impure --expr 'with (import <nixpkgs> { config = { }; overlays = [ ]; }); emacs.pkgs.withPackages (ps: [ ps.magit ])'`
2. `export PATH=$PWD/result/bin:$PATH`
3. `emacs --init-directory=$(mktemp -d)`
4. M-x restart-emacs RET
5. M-x magit RET

There is no error in step 5, which means the restarted Emacs can find its packages.
