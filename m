From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Thu, 04 Apr 2024 14:51:23 +0000
Message-ID: <301354.c2037427496@nixpkgs.nixlore.dev>
In-Reply-To: <301354@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#issuecomment-2037427496
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building libgit2 and libarchive on macOS 10.13 fails because of kyua having a failing test:
> 
> `utils/process/executor_pid_test:pid_wrap -> failed: Line 114: current != -1 no t met [0.012s]`

If you try rebuilding it again (possibly just that drv), does it succeed? I noticed a handful of Kyua tests were flakey on x86_64-darwin, but I was hoping it was a local problem. I may also disable this whole chunk of tests on Darwin since it doesn’t support `UF_UNNOUNLINK`.
