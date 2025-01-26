From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo-re-engineered: 1.4.9 -> 2.0.0
Date: Sun, 26 Jan 2025 16:29:58 +0000
Message-ID: <376943.c2614494525@nixpkgs.nixlore.dev>
In-Reply-To: <376943@nixpkgs.nixlore.dev>
References: <376943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376943#issuecomment-2614494525
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> builds but doesn't run:
>
> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-376943]$ katawa-shoujo-re-engineered
> 
> Full traceback:
>   File "renpy/common/00steam.rpy", line 842, in script
>     init -1499 python in achievement:
>   File "/nix/store/q5jwgfkyhlby3bjw3r5hhpdvzi8s1w31-renpy-8.3.1.24090601/share/renpy/renpy/ast.py", line 821, in execute
>     renpy.python.py_exec_bytecode(self.code.bytecode, self.hide, store=self.store)
>   File "/nix/store/q5jwgfkyhlby3bjw3r5hhpdvzi8s1w31-renpy-8.3.1.24090601/share/renpy/renpy/python.py", line 1178, in py_exec_bytecode
>     exec(bytecode, globals, locals)
>   File "renpy/common/00steam.rpy", line 1030, in <module>
>     steam_preinit()
>   File "renpy/common/00steam.rpy", line 938, in steam_preinit
>     with open(steam_appid_fn, "w") as f:
> OSError: [Errno 30] Read-only file system: '/nix/store/3i8fa331nr390ylkf1xka5ah0hvbvfbs-python3-3.11.11/bin/steam_appid.txt'
> 
> While running game code:
>   File "renpy/common/00steam.rpy", line 842, in script
>     init -1499 python in achievement:
>   File "renpy/common/00steam.rpy", line 1030, in <module>
>     steam_preinit()
>   File "renpy/common/00steam.rpy", line 938, in steam_preinit
>     with open(steam_appid_fn, "w") as f:
> OSError: [Errno 30] Read-only file system: '/nix/store/3i8fa331nr390ylkf1xka5ah0hvbvfbs-python3-3.11.11/bin/steam_appid.txt'
> ```
same on my machine
