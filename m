From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] testers.hasPkgConfigModules: add optional version check
Date: Thu, 09 May 2024 12:41:02 +0000
Message-ID: <307770.c2102586718@nixpkgs.nixlore.dev>
In-Reply-To: <307770@nixpkgs.nixlore.dev>
References: <307770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307770#issuecomment-2102586718
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect indicates this commit broke `python3.tests.pkg-config` (for all python versions).
```
1e9d263dd71d0b42baa8b0d6699864af9fbb669f is the first bad commit
commit 1e9d263dd71d0b42baa8b0d6699864af9fbb669f
Author: nicoo <nicoo@mur.at>
Date:   Mon Apr 29 16:33:54 2024 +0000

    testers.hasPkgConfigModules: Optionally check each module's version

 .../testers/hasPkgConfigModules/tester.nix         | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)
```
```
 > checking pkg-config module python3 in /nix/store/m51f0kclg01xdc0mjxqs5cpyaxqbqhg5-python3-3.12.3
 > ❌ pkg-config module python3 exists and has version 3.12 when 3.12.3 was expected
 > 1 version mismatches
