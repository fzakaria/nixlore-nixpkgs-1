From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: python312Packages.nicegui: update postPatch to fit to changed pyproject.toml
Date: Sat, 01 Mar 2025 19:30:30 +0000
Message-ID: <383925.c2692378155@nixpkgs.nixlore.dev>
In-Reply-To: <383925@nixpkgs.nixlore.dev>
References: <383925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383925#issuecomment-2692378155
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a postPatch line that fixes the version in the `pyproject.toml` line. This actually changes the directory of the static files but unfortunately does not avoid the error.
Running the nix-shell mentioned above, I get the same error:
```
nix-shell shell-patched-minimal.nix 
this derivation will be built:
  /nix/store/hyqxpkxjnbcw1g6xwlvlgglldr6kq2hs-python3-3.12.8-env.drv
building '/nix/store/hyqxpkxjnbcw1g6xwlvlgglldr6kq2hs-python3-3.12.8-env.drv'...
created 384 symlinks in user environment

[nix-shell:~/Documents/Computer/Programmierprojekte/flinventory-gui]$ python
Python 3.12.8 (main, Dec  3 2024, 18:42:41) [GCC 14.2.1 20241116] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import nicegui
>>> nicegui.ui.run()
disabling auto-reloading because is is only supported when running from a file
NiceGUI ready to go on http://localhost:8080, and http://192.168.178.128:8080
http://127.0.0.1:8080/_nicegui/2.11.1/static/nicegui.css not found
http://127.0.0.1:8080/_nicegui/2.11.1/static/fonts.css not found
http://127.0.0.1:8080/_nicegui/2.11.1/static/quasar.prod.css not found
[........]
```
