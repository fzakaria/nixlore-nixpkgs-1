From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupyter-themes: init at 0.20.0
Date: Mon, 15 Sep 2025 12:06:03 +0000
Message-ID: <417866.r3224286420@nixpkgs.nixlore.dev>
In-Reply-To: <417866@nixpkgs.nixlore.dev>
References: <417866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417866#pullrequestreview-3224286420
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why, testing this fails:
```
nix-shell -p 'python3.withPackages (p: [ p.jupyter-themes ])' -I nixpkgs=. --run python3
>>> import jupyterthemes
Traceback (most recent call last):
  File "<python-input-0>", line 1, in <module>
    import jupyterthemes
  File "/nix/store/wn1mr9sh3qyb9anhxfr2vjjgziqys9c3-python3-3.13.4-env/lib/python3.13/site-packages/jupyterthemes/__init__.py", line 5, in <module>
    from . import stylefx
  File "/nix/store/wn1mr9sh3qyb9anhxfr2vjjgziqys9c3-python3-3.13.4-env/lib/python3.13/site-packages/jupyterthemes/stylefx.py", line 2, in <module>
    import lesscpy
ModuleNotFoundError: No module named 'lesscpy'
```
