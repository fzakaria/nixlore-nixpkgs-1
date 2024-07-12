From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nicstat: init at 0-unstable-2018-05-09
Date: Fri, 12 Jul 2024 12:39:44 +0000
Message-ID: <324417.r2174630622@nixpkgs.nixlore.dev>
In-Reply-To: <324417@nixpkgs.nixlore.dev>
References: <324417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324417#pullrequestreview-2174630622
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this really needed? The repository seems to be archived and the last commit is from 6 years ago. No offense but it sounds like a maintenance burden and a magnet for attracting CVEs.

EDIT: and this does not compile on `aarch64-darwin` so I don't know the point for setting `unix` in `meta.platforms`.
```log
johnrtitor@darwin01 ~ % nix build "github:nixos/nixpkgs/refs/pull/324417/merge#nicstat" --print-out-paths
error: builder for '/nix/store/4yaxj1f6c1wlg3qpk6kw2nz9yc711hzl-nicstat-0-unstable-2018-05-09.drv' failed with exit code 1;
       last 10 log lines:
       > nicstat.c:2804:3: error: call to undeclared function 'update_stats'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
       >                 update_stats(net_dev);
       >                 ^
       > nicstat.c:2857:6: warning: add explicit braces to avoid dangling else [-Wdangling-else]
       >                         } else {
       >                           ^
       > nicstat.c:2891:4: error: call to undeclared function 'sleep_for'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
       >                         sleep_for(pause_m, &now);
       >                         ^
       > 1 warning and 17 errors generated.
       For full logs, run 'nix log /nix/store/4yaxj1f6c1wlg3qpk6kw2nz9yc711hzl-nicstat-0-unstable-2018-05-09.drv'.
nix build "github:nixos/nixpkgs/refs/pull/324417/merge#nicstat"   2.22s user 12.50s system 39% cpu 37.506 total
1 johnrtitor@darwin01 ~ %                                                                                                 
```
