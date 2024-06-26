From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 3.2.0 -> 3.2.1
Date: Wed, 26 Jun 2024 22:46:47 +0000
Message-ID: <322595.c2192742645@nixpkgs.nixlore.dev>
In-Reply-To: <322595@nixpkgs.nixlore.dev>
References: <322595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322595#issuecomment-2192742645
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what that means, an impurity in the environment? In any case, the package does build, it's the nix shell that is failing:
```
4 packages built:
qutebrowser qutebrowser-qt5 qutebrowser-qt5.dist qutebrowser.dist

$ /nix/store/j7rp0y3ii1w3dlbflbxlv4g7hbaaz3bs-nix-2.18.2/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path iw/pr-322595/nixpkgs --argstr nixpkgs-config-path /tmp/tmph4we09hr.nix --argstr attrs-path cache/nixpkgs-review/pr-322595/attrs.nix --nix-path nixpkgs=cache/nixpkgs-review/pr-322595/nixpkgs nixpkgs-overlays=/tmp/tmpxelb7v54 /nix/store/rx6laqr63fhb15sysy8z4magbijb8g0i-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix
Error: detected mismatched Qt dependencies:
    /nix/store/19lq8qw1h24vrl1l0qxc96v1g8ysscqc-qtbase-5.15.14-dev
    /nix/store/vzhlcx5vzicjkbb9i37ryslaa6s3gb57-qtbase-6.7.1
```
