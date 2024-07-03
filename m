From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nyx: python 3.11 compat fix
Date: Wed, 03 Jul 2024 15:13:56 +0000
Message-ID: <275518.c2206494872@nixpkgs.nixlore.dev>
In-Reply-To: <275518@nixpkgs.nixlore.dev>
References: <275518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275518#issuecomment-2206494872
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this problem still persists, although now a new issue seems to have emerged (with 24.05 maybe). Launching crashes instantly with the following error message
```
Traceback (most recent call last):
  File "/nix/store/kgxmqxnpaqm2pizsi2xf5b05lxh04b7a-nyx-2.1.0/bin/.nyx-wrapped", line 6, in <module>
    from nyx.__init__ import main
  File "/nix/store/kgxmqxnpaqm2pizsi2xf5b05lxh04b7a-nyx-2.1.0/lib/python3.11/site-packages/nyx/__init__.py", line 767, in <module>
    import nyx.panel.log
  File "/nix/store/kgxmqxnpaqm2pizsi2xf5b05lxh04b7a-nyx-2.1.0/lib/python3.11/site-packages/nyx/panel/log.py", line 69, in <module>
    NYX_LOGGER = log.LogBuffer(log.Runlevel.DEBUG, yield_records = True)
                 ^^^^^^^^^^^^^
AttributeError: module 'stem.util.log' has no attribute 'LogBuffer'
```
