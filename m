From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: 3.11 -> 3.12
Date: Fri, 25 Apr 2025 13:01:29 +0000
Message-ID: <397374.c2830369998@nixpkgs.nixlore.dev>
In-Reply-To: <397374@nixpkgs.nixlore.dev>
References: <397374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397374#issuecomment-2830369998
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross compilation is broken (staging-next)
```
% nix-build . -A pkgsCross.aarch64-multiplatform.diffutils
<........>
checking for struct sigaction.sa_sigaction... yes
checking for sigprocmask... (cached) yes
checking for stack direction... grows down
checking for stack_t... yes
checking for working sigaltstack... guessing yes
checking for correct stack_t interpretation... guessing yes
checking for ssize_t... yes
checking whether stat handles trailing slashes on files... guessing yes
checking for struct stat.st_atim.tv_nsec... yes
checking whether struct stat.st_atim is of type struct timespec... yes
checking for struct stat.st_birthtimespec.tv_nsec... no
checking for struct stat.st_birthtimensec... no
checking for struct stat.st_birthtim.tv_nsec... no
checking for va_copy... yes
checking for stpcpy... yes
checking for strcasecmp... yes
checking whether strcasecmp works... configure: error: in '/build/diffutils-3.12':
configure: error: cannot run test program while cross compiling
See 'config.log' for more details
```
It works with 1cced96c8d718c0c9b601b3a97958699a8c521f3 reverted
