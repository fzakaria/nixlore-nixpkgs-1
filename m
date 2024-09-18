From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to rewrite emacs packages updater.
Date: Wed, 18 Sep 2024 23:20:09 +0000
Message-ID: <330595.c2359614370@nixpkgs.nixlore.dev>
In-Reply-To: <330595@nixpkgs.nixlore.dev>
References: <330595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330595#issuecomment-2359614370
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> assuming cache.nixos.org keeps all FODs, then it is not a reproducibility issue for packages in Nixpkgs. Only third party projects re-using package generation infra of Nixpkgs, such as emacs-overlay, have this reproducibility issue.

I recently find this is not entirely true when working on https://github.com/NixOS/nixpkgs/issues/335442.  Currently, only a subset of all elisp packages are available on cache.nixos.org, which means not all ELPA tarballs are cached.  If a tarball is deleted by upstream, building that elisp package gives you a 404 error.  A minimal reproducible example:

```console
> nix build 'github:nixos/nixpkgs?rev=99dc8785f6a0adac95f5e2ab05cc2e1bf666d172#emacs.pkgs.elpaDevelPackages.auctex'
error: builder for '/nix/store/aan4s2w979888pq1daa5l5ar4bh062vb-auctex-14.0.6.0.20240819.102544.tar.drv' failed with exit code 1;
       last 10 log lines:
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       >
       > trying https://elpa.gnu.org/devel/auctex-14.0.6.0.20240819.102544.tar.lz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download auctex-14.0.6.0.20240819.102544.tar from any mirror
       For full logs, run 'nix log /nix/store/aan4s2w979888pq1daa5l5ar4bh062vb-auctex-14.0.6.0.20240819.102544.tar.drv'.
error: 1 dependencies of derivation '/nix/store/lda5ss5bwp1cx6qdfl9vichw53lfazdi-emacs-auctex-14.0.6.0.20240819.102544.drv' failed to build
```

I think building tarballs for ELPA packages from source code, instead of downloading tarballs directly, is a good idea.

An alternative method is to make all elisp packages be available on cache.nixos.org, which, I think, is worse.
