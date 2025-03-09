From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nicegui: patch version in pyproject.toml
Date: Sun, 09 Mar 2025 12:13:26 +0000
Message-ID: <386199.c2708826754@nixpkgs.nixlore.dev>
In-Reply-To: <386199@nixpkgs.nixlore.dev>
References: <386199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386199#issuecomment-2708826754
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Their answer was that everything is specified in the `publish.yml` file. The only information I could find there was setting the version via a poetry command (fixed that) and `poetry publish --build`. So I ran in the source of nicegui
```
nix-shell -p poetry
$ poetry build
```
and voilá the source distribution and the wheel found in `dist` include the static files in a `static` directory.

So the next question is: what is `nix-build` actually executing and how do I tell it to run poetry build? I do not know how to check that since `NIX_DEBUG=7 nix-build -A python312Packages.nicegui --show-trace` is only telling me
```
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built nicegui-2.11.1-py3-none-any.whl
```
