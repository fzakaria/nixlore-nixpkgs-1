From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: Fix QTile restart environment
Date: Fri, 31 May 2024 12:13:33 +0000
Message-ID: <299843.c2141940124@nixpkgs.nixlore.dev>
In-Reply-To: <299843@nixpkgs.nixlore.dev>
References: <299843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299843#issuecomment-2141940124
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qtile `xorg` user here.

Current my config is running on nixpkgs unstable at [this commit](https://github.com/NixOS/nixpkgs/5710852ba686cc1fd0d3b8e22b3117d43ba374c2) (2024-05-21).
Using `pkill -f qtile -SIGUSR2` to restart, seems to work fine
```
...
2024-05-31 13:55:42,431 WARNING libqtile lifecycle.py:_atexit():L33 Restarting Qtile with os.execv(...)
```

However, I updated my flake inputs to [this commit](https://github.com/NixOS/nixpkgs/ef54ee70744c03cfa5ed7cea4e3d96d84cdcb39a) (2024-05-31) and the same manipulation yield the following error:
```
...
2024-05-31 13:55:42,431 WARNING libqtile lifecycle.py:_atexit():L33 Restarting Qtile with os.execv(...)
2024-05-31 14:07:14,632 WARNING libqtile lifecycle.py:_atexit():L33 Restarting Qtile with os.execv(...)
2024-05-31 14:07:16,705 WARNING libqtile lifecycle.py:_atexit():L33 Restarting Qtile with os.execv(...)
``` 
(accidentally restart it twice)

---

With 
```diff
 windowManager.qtile = {
   enable = true;
   backend = "x11";
+ extraPackages = ps: [ ps.qtile-extras ];
 };
```
it seems to work fine too
```
...
2024-05-31 14:07:16,705 WARNING libqtile lifecycle.py:_atexit():L33 Restarting Qtile with os.execv(...)
2024-05-31 14:12:13,115 WARNING libqtile lifecycle.py:_atexit():L33 Restarting Qtile with os.execv(...)
```

Am i missing anything?
