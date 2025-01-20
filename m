From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pygame-sdl2: 2.1.0 -> 8.3.1.24090601; modernize derivation
Date: Mon, 20 Jan 2025 16:19:54 +0000
Message-ID: <374642.c2602824845@nixpkgs.nixlore.dev>
In-Reply-To: <374642@nixpkgs.nixlore.dev>
References: <374642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374642#issuecomment-2602824845
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I'm seeing, I'm guessing we should keep `cython_0` `setuptools` `wheel` as before to use arguments instead of `python3.pkgs` because that seems to be the problem for: 
```
ERROR Backend 'setuptools.build_meta:__legacy__' is not available.
```

At least it works for python3.11 and 3.12, because cython-0.29.37.1 doesn't support interpreter python3.13
