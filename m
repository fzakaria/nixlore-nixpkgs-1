From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Canaille: Web frontend not configurable, CLI crashes
Date: Mon, 17 Feb 2025 11:39:40 +0000
Message-ID: <377713.c2662864359@nixpkgs.nixlore.dev>
In-Reply-To: <377713@nixpkgs.nixlore.dev>
References: <377713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377713#issuecomment-2662864359
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is meanwhile a new version in nixpgks, but the command I used was:

canaille --help

This now gives:

```
Traceback (most recent call last):
  File "/nix/store/y3rndwph45d1y1d7cc38myfynar1jw9h-python3.12-flask-3.1.0/lib/python3.12/site-packages/flask/cli.py", line 653, in list_commands
    rv.update(info.load_app().cli.list_commands(ctx))
              ^^^^^^^^^^^^^^^
  File "/nix/store/y3rndwph45d1y1d7cc38myfynar1jw9h-python3.12-flask-3.1.0/lib/python3.12/site-packages/flask/cli.py", line 342, in load_app
    app = self.create_app()
          ^^^^^^^^^^^^^^^^^
  File "/nix/store/9nsiks5vqr5cwrfqkn3i7khd5hknqwmh-canaille-0.0.57/lib/python3.12/site-packages/canaille/__init__.py", line 105, in create_app
    from .app.templating import setup_themer
ImportError: cannot import name 'setup_themer' from 'canaille.app.templating' (/nix/store/9nsiks5vqr5cwrfqkn3i7khd5hknqwmh-canaille-0.0.57/lib/python3.12/site-packages/canaille/app/templating.py)

```

To reproduce the environment: current checkout of nixpgks  (64949102ca2dcedb9edac83871ff0cf84313405b) + 

`nix shell .#canaille`
