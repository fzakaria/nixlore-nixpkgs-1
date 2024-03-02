From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: 5.4.6 -> 5.6.0
Date: Sat, 02 Mar 2024 16:05:56 +0000
Message-ID: <291205.c1974838835@nixpkgs.nixlore.dev>
In-Reply-To: <291205@nixpkgs.nixlore.dev>
References: <291205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291205#issuecomment-1974838835
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect believes this regressed the tests of libbacktrace
```
5c7c19cc7ef416b2f4a154263c6d04a50bbac86c is the first bad commit
commit 5c7c19cc7ef416b2f4a154263c6d04a50bbac86c
Author: Sergei Trofimovich <slyich@gmail.com>
Date:   Sat Feb 24 18:15:35 2024 +0000

    xz: 5.4.6 -> 5.6.0
    
    Changes: https://github.com/tukaani-project/xz/releases/tag/v5.6.0

 pkgs/tools/compression/xz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
```
https://github.com/ianlancetaylor/libbacktrace/issues/118
