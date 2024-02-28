From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: debugpy halts any build at the check phase
Date: Wed, 28 Feb 2024 09:17:49 +0000
Message-ID: <262000.c1968550760@nixpkgs.nixlore.dev>
In-Reply-To: <262000@nixpkgs.nixlore.dev>
References: <262000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262000#issuecomment-1968550760
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They all block in 

```
debugpy>   File "/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/threading.py", line 327, in wait
debugpy>     waiter.acquire()
```

which could imply a deadlock. But I also ran it without xdist, which didn't help one bit.
