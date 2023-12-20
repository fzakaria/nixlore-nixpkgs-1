From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sqitchPg does not work on NixOS 23.11
Date: Wed, 20 Dec 2023 15:31:19 +0000
Message-ID: <275647.c1864680288@nixpkgs.nixlore.dev>
In-Reply-To: <275647@nixpkgs.nixlore.dev>
References: <275647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275647#issuecomment-1864680288
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have checked out `nixpkgs` locally and ran the same commands as you did.
```bash
[me@mymachine:~/dev/public/nixpkgs]$ git co master 
Switched to branch 'master'
Your branch is up to date with 'origin/master'.

[me@mymachine:~/dev/public/nixpkgs]$ git st
On branch master
Your branch is up to date with 'origin/master'.

nothing to commit, working tree clean

[me@mymachine:~/dev/public/nixpkgs]$ git last 
commit 7d1cd12633cb12eb05014ccd33d6931691b52ce9 (HEAD -> master, upstream/master, origin/master, origin/HEAD)
Merge: 1a499bdaea04 0066ffc7444a
Author: Nick Cao <nickcao@nichi.co>
Date:   Wed Dec 20 09:29:43 2023 -0500

    Merge pull request #275634 from Kiskae/nvidia/535.43.22
    
    linuxPackages.nvidia_x11_vulkan_beta: 535.43.20 -> 535.43.22

[me@mymachine:~/dev/public/nixpkgs]$ nix build .#sqitchPg

[me@mymachine:~/dev/public/nixpkgs]$ result/bin/sqitch --version
Constants from lexical variables potentially modified elsewhere are no longer permitted at /nix/store/fx9hkrym88ahxkibcqnkl8907vakbqvg-perl-5.38.2/lib/perl5/5.38.2/constant.pm line 41.
BEGIN failed--compilation aborted at /nix/store/fx9hkrym88ahxkibcqnkl8907vakbqvg-perl-5.38.2/lib/perl5/5.38.2/constant.pm line 45.
Compilation failed in require at /nix/store/fx9hkrym88ahxkibcqnkl8907vakbqvg-perl-5.38.2/lib/perl5/5.38.2/Getopt/Long.pm line 222.
BEGIN failed--compilation aborted at /nix/store/fx9hkrym88ahxkibcqnkl8907vakbqvg-perl-5.38.2/lib/perl5/5.38.2/Getopt/Long.pm line 222.
Compilation failed in require at /nix/store/wg3dab1g2gn94b4948sdq9z5q4fg1c3d-perl5.38.2-App-Sqitch-1.4.0/lib/perl5/site_perl/5.38.2/App/Sqitch.pm line 9.
BEGIN failed--compilation aborted at /nix/store/wg3dab1g2gn94b4948sdq9z5q4fg1c3d-perl5.38.2-App-Sqitch-1.4.0/lib/perl5/site_perl/5.38.2/App/Sqitch.pm line 9.
Compilation failed in require at /nix/store/dp2qkk54w9fxzj6zy94kakv5cl2bhy07-sqitch-pg-1.4.0/bin/.sqitch-wrapped line 13.
BEGIN failed--compilation aborted at /nix/store/dp2qkk54w9fxzj6zy94kakv5cl2bhy07-sqitch-pg-1.4.0/bin/.sqitch-wrapped line 13.

[me@mymachine:~/dev/public/nixpkgs]$ git co nixos-23.11 
Switched to branch 'nixos-23.11'
Your branch is up to date with 'upstream/nixos-23.11'.

[me@mymachine:~/dev/public/nixpkgs]$ git st
On branch nixos-23.11
Your branch is up to date with 'upstream/nixos-23.11'.

nothing to commit, working tree clean

[me@mymachine:~/dev/public/nixpkgs]$ git last 
commit d02ffbbe834b5599fc5f134e644e49397eb07188 (HEAD -> nixos-23.11, upstream/nixos-23.11)
Merge: 9de4582e6679 20a44fa86515
Author: Peder Bergebakken Sundt <pbsds@hotmail.com>
Date:   Mon Dec 18 18:49:22 2023 +0100

    Merge pull request #275069 from NixOS/backport-272697-to-release-23.11
    
    [Backport release-23.11] xyce: 7.6.0 -> 7.7.0

[me@mymachine:~/dev/public/nixpkgs]$ nix build .#sqitchPg

[me@mymachine:~/dev/public/nixpkgs]$ result/bin/sqitch --version
Constants from lexical variables potentially modified elsewhere are no longer permitted at /nix/store/afz9z2iczjx13i66ymwwinwp2zvgc1ck-perl-5.38.0/lib/perl5/5.38.0/constant.pm line 41.
BEGIN failed--compilation aborted at /nix/store/afz9z2iczjx13i66ymwwinwp2zvgc1ck-perl-5.38.0/lib/perl5/5.38.0/constant.pm line 45.
Compilation failed in require at /nix/store/afz9z2iczjx13i66ymwwinwp2zvgc1ck-perl-5.38.0/lib/perl5/5.38.0/Getopt/Long.pm line 222.
BEGIN failed--compilation aborted at /nix/store/afz9z2iczjx13i66ymwwinwp2zvgc1ck-perl-5.38.0/lib/perl5/5.38.0/Getopt/Long.pm line 222.
Compilation failed in require at /nix/store/f18qfbr6y94k43g7nija4rhvg1xjnggr-perl5.38.0-App-Sqitch-1.4.0/lib/perl5/site_perl/5.38.0/App/Sqitch.pm line 9.
BEGIN failed--compilation aborted at /nix/store/f18qfbr6y94k43g7nija4rhvg1xjnggr-perl5.38.0-App-Sqitch-1.4.0/lib/perl5/site_perl/5.38.0/App/Sqitch.pm line 9.
Compilation failed in require at /nix/store/bij7i7q4bwy5jr0a5kyb85hq9awnj8gv-sqitch-pg-1.4.0/bin/.sqitch-wrapped line 13.
BEGIN failed--compilation aborted at /nix/store/bij7i7q4bwy5jr0a5kyb85hq9awnj8gv-sqitch-pg-1.4.0/bin/.sqitch-wrapped line 13.
```
