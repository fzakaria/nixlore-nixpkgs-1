From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-mail: disable broken tests
Date: Thu, 17 Oct 2024 22:18:19 +0000
Message-ID: <349408.c2420715112@nixpkgs.nixlore.dev>
In-Reply-To: <349408@nixpkgs.nixlore.dev>
References: <349408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349408#issuecomment-2420715112
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- powerdns-admin

  8 packages built:

- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- python311Packages.flask-mail
- python311Packages.flask-mail.dist
- python312Packages.flask-mail
- python312Packages.flask-mail.dist

The `powerdns-admin` build failure looks unrelated:
```text
Error: While importing 'powerdnsadmin', an ImportError was raised:

Traceback (most recent call last):
  File "/nix/store/jwnh6qhxjys48v8xnjg10fzh5i6dqk6s-python3.12-flask-3.0.3/lib/python3.12/site-packages/flask/cli.py", l>
    __import__(module_name)
  File "/build/source/powerdnsadmin/__init__.py", line 7, in <module>
    from .lib import utils
  File "/build/source/powerdnsadmin/lib/utils.py", line 9, in <module>
    from distutils.version import StrictVersion
ModuleNotFoundError: No module named 'distutils'
```
