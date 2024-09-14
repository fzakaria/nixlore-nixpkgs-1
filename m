From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reaper's "Show REAPER resource path in finder/explorer" button is non-functional
Date: Sat, 14 Sep 2024 23:09:24 +0000
Message-ID: <341752.c2351210055@nixpkgs.nixlore.dev>
In-Reply-To: <341752@nixpkgs.nixlore.dev>
References: <341752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341752#issuecomment-2351210055
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the `xdg-open` is hardcoded and not found:
```
27172 execve("/usr/bin/xdg-open", ["/usr/bin/xdg-open", "/home/pancaek/.config/REAPER"], 0x7ffd718c7b38 /* 100 vars */ <unfinished ...>
...
27172 <... execve resumed>)             = -1 ENOENT (No such file or directory)
```
Since you're on nixos that may be tricky to solve. We could try something like buildFHSEnv, but in practice reaper should solve this by not hardcoding the path.

I'll play with this later.
