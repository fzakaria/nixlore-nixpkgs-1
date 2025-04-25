From: "sybereal" <sybereal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lintspec: fetch-cargo-vendor-util fails during build
Date: Fri, 25 Apr 2025 11:24:25 +0000
Message-ID: <385366.c2830147950@nixpkgs.nixlore.dev>
In-Reply-To: <385366@nixpkgs.nixlore.dev>
References: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366#issuecomment-2830147950
X-GitHub-Login: sybereal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experienced what may be the same issue on a Linux host, although the error message is slightly different:
```
 > Running phase: unpackPhase
 > unpacking source archive /nix/store/bl5h6hy8p6v8m2yqinvnk020r11pnybb-source
 > source root is source
 > Running phase: patchPhase
 > Running phase: updateAutotoolsGnuConfigScriptsPhase
 > Running phase: buildPhase
 > Traceback (most recent call last):
 >   File "/nix/store/20lygcsj1cc7bbqwgnzqwrccsw5azlih-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 16, in <module>
 >     import requests
 >   File "/nix/store/g9pci3lzsm5mk5xsb02qh5fxq94r1y53-python3-3.12.9-env/lib/python3.12/site-packages/requests/__init__.py", line 164, in <module>
 >     from .api import delete, get, head, options, patch, post, put, request
 >   File "/nix/store/g9pci3lzsm5mk5xsb02qh5fxq94r1y53-python3-3.12.9-env/lib/python3.12/site-packages/requests/api.py", line 11, in <module>
 >     from . import sessions
 >   File "/nix/store/g9pci3lzsm5mk5xsb02qh5fxq94r1y53-python3-3.12.9-env/lib/python3.12/site-packages/requests/sessions.py", line 15, in <module>
 >     from .adapters import HTTPAdapter
 >   File "/nix/store/g9pci3lzsm5mk5xsb02qh5fxq94r1y53-python3-3.12.9-env/lib/python3.12/site-packages/requests/adapters.py", line 81, in <module>
 >     _preloaded_ssl_context.load_verify_locations(
 > FileNotFoundError: [Errno 2] No such file or directory
```
For me, setting the sandbox to relaxed as suggested by others in this thread resolved the issue.
