From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: quodlibet-full
Date: Mon, 06 May 2024 15:31:21 +0000
Message-ID: <309588.c2096308286@nixpkgs.nixlore.dev>
In-Reply-To: <309588@nixpkgs.nixlore.dev>
References: <309588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309588#issuecomment-2096308286
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this as well earlier today, I'm currently trying to bisect https://hydra.nixos.org/build/258311308, but it's taking a while...

Progress so far:
```
$ git bisect log
git bisect start
# status: waiting for both good and bad commits
# good: [6373e729b7f7876edf9dd07ae22ee21d961652eb] Merge pull request #308663 from r-ryantm/auto-update/focuswriter
git bisect good 6373e729b7f7876edf9dd07ae22ee21d961652eb
# status: waiting for bad commit, 1 good commit known
# bad: [5fd8536a9a5932d4ae8de52b7dc08d92041237fc] Merge pull request #308821 from ninelore/update-vscode
git bisect bad 5fd8536a9a5932d4ae8de52b7dc08d92041237fc
# bad: [8c0a56a94fcf7bb62c3455de8d2727c2c73f0e14] Merge branch 'staging' into staging-next
git bisect bad 8c0a56a94fcf7bb62c3455de8d2727c2c73f0e14
# bad: [b5dda802437d6eccea277c9b851e8d98c826607e] ffado: remove unused kernel argument, cleanup python env creation
git bisect bad b5dda802437d6eccea277c9b851e8d98c826607e
# good: [110cf9732b0d479b872067f9a7fc8dba548053d7] Merge staging-next into staging
git bisect good 110cf9732b0d479b872067f9a7fc8dba548053d7
# bad: [19f23dfdde80134846aa93cf3ad35d3d7ea272be] llvmPackages_16.llvm: actually enable libLLVMGold.so
git bisect bad 19f23dfdde80134846aa93cf3ad35d3d7ea272be
# good: [078d4f8312cddf7f19b6b9e0349f0e6f0e22d649] Merge pull request #300495 from r-ryantm/auto-update/re2
git bisect good 078d4f8312cddf7f19b6b9e0349f0e6f0e22d649
# good: [98becd63e793c8fb5efcfc3ab02403840b93547d] Merge staging-next into staging
git bisect good 98becd63e793c8fb5efcfc3ab02403840b93547d
# bad: [608f864abd69f17dd1d023dbe571081101942b70] Merge pull request #302175 from trofi/snappy-update
git bisect bad 608f864abd69f17dd1d023dbe571081101942b70
# good: [56fc01663d11d6cca8c0e8fce9517d4fd37d794c] openssl: update comments and add 1.1 deprecation notice
git bisect good 56fc01663d11d6cca8c0e8fce9517d4fd37d794c
# bad: [bb2f5e12c592c33e640ab15cb44c254e0dd4b7ac] Merge #305506: gdk-pixbuf: 2.42.10 -> 2.42.11
git bisect bad bb2f5e12c592c33e640ab15cb44c254e0dd4b7ac

```

Rebuilds are like 500+ packages each so far, very painful.

EDIT: Not quite done bisecting, but I'm suspecting 676ca4e68f512dadba80fb87893ea6e1e4d3e116
