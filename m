From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.bash
Date: Thu, 12 Sep 2024 14:00:29 +0000
Message-ID: <333338.c2346381749@nixpkgs.nixlore.dev>
In-Reply-To: <333338@nixpkgs.nixlore.dev>
References: <333338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333338#issuecomment-2346381749
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > autoreconfHook will fix that EDIT: but there will be infinite recursion, with autoconf too. EDIT EDIT: We can just use stdenv.hostPlatform.isMinGW conditionals
> 
> Just to make sure I understood it correctly: You can't compile bash with mingw using the code yet, right?
> 
> With your changes, I get
> 
> ```
> error: builder for '/nix/store/19gh74qxjk3ykkxc0jgbb3vkiz77gkdh-bash-x86_64-w64-mingw32-5.2p26.drv' failed with exit code 1;
>        last 10 log lines:
>        > autoheader: warning: missing template: ULIMIT_MAXFDS
>        > autoheader: warning: missing template: UNDER_SYS_SIGLIST_DECLARED
>        > autoheader: warning: missing template: UNUSABLE_RT_SIGNALS
>        > autoheader: warning: missing template: USING_BASH_MALLOC
>        > autoheader: warning: missing template: WCONTINUED_BROKEN
>        > autoheader: warning: missing template: clock_t
>        > autoheader: warning: missing template: sig_atomic_t
>        > autoheader: warning: missing template: sigset_t
>        > autoheader: warning: missing template: socklen_t
>        > autoreconf: error: /nix/store/r3jjjnf7fmbhw3cmm1fr2s9q1zcpv8ji-autoconf-2.72/bin/autoheader failed with exit status: 1
>        For full logs, run 'nix-store -l /nix/store/19gh74qxjk3ykkxc0jgbb3vkiz77gkdh-bash-x86_64-w64-mingw32-5.2p26.drv'.
> ```

Yep
