From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: python312Packages.nicegui: update postPatch to fit to changed pyproject.toml
Date: Sun, 23 Feb 2025 09:31:45 +0000
Message-ID: <383925.c2676738637@nixpkgs.nixlore.dev>
In-Reply-To: <383925@nixpkgs.nixlore.dev>
References: <383925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383925#issuecomment-2676738637
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to use this version in a nix-shell but unfortunately upon starting nicegui, I get `*.css` not found. The static files are missing.

To reproduce, use the python file `niceguiminimal.py`
```python
import nicegui
print(nicegui.__version__)
nicegui.ui.label("Hello World")
nicegui.ui.run()
```
the nix-shell
```nix
let
  pkgs = import (builtins.fetchGit
    url = "https://github.com/belamu/nixpkgs";
    ref = "patch-1";
  }) {};
in pkgs.mkShell {
    packages = with pkgs; [
      (python312.withPackages (python-pkgs: with python-pkgs; [
        nicegui
      ]))];}
```
and run `python niceguiminimal.py`. Then the output is
```
2.11.0.dev0
2.11.0.dev0
NiceGUI ready to go on http://localhost:8080, and http://172.20.30.202:8080
http://127.0.0.1:8080/_nicegui/2.11.0.dev0/static/nicegui.css not found
http://127.0.0.1:8080/_nicegui/2.11.0.dev0/static/quasar.prod.css not found
http://127.0.0.1:8080/_nicegui/2.11.0.dev0/static/es-module-shims.js not found
http://127.0.0.1:8080/_nicegui/2.11.0.dev0/static/socket.io.min.js not found
http://127.0.0.1:8080/_nicegui/2.11.0.dev0/static/tailwindcss.min.js not found
http://127.0.0.1:8080/_nicegui/2.11.0.dev0/static/fonts.css not found
http://127.0.0.1:8080/_nicegui/2.11.0.dev0/static/nicegui.js not found
http://127.0.0.1:8080/_nicegui/2.11.0.dev0/static/lang/en-US.umd.prod.js not found
http://127.0.0.1:8080/_nicegui/2.11.0.dev0/static/vue.global.prod.js not found
http://127.0.0.1:8080/_nicegui/2.11.0.dev0/static/quasar.umd.prod.js not found
http://127.0.0.1:8080/_nicegui/2.11.0.dev0/static/tailwindcss.min.js not found
http://127.0.0.1:8080/_nicegui/2.11.0.dev0/static/vue.global.prod.js not found
http://127.0.0.1:8080/_nicegui/2.11.0.dev0/static/quasar.umd.prod.js not found
http://127.0.0.1:8080/_nicegui/2.11.0.dev0/static/nicegui.js not found
http://127.0.0.1:8080/_nicegui/2.11.0.dev0/static/lang/en-US.umd.prod.js not found
```
And the web ui shows
` Connection lost. Trying to reconnect... `

Is the version string boggling it up?
It does not fit to the version you've set in the nix-file.
When I start the `niceguiminimal.py` via venv and pip install, I get version 2.11.1 and no error.

For some reason, the v2.11.1 tag code from nicegui has version 2.11.0-dev specified in the pyproject.toml. Either someone forgot to update it, or that's how it should work. Don't know how they "fixed" it in the mypy version.
