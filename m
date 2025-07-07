From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] py-wacz: init at 0.5.0
Date: Mon, 07 Jul 2025 15:59:25 +0000
Message-ID: <420437.c3045720592@nixpkgs.nixlore.dev>
In-Reply-To: <420437@nixpkgs.nixlore.dev>
References: <420437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420437#issuecomment-3045720592
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I can't reproduce the failure (either `frictionless` or `wacz`, in either Python version). The following snippet suggests there's some `PYTHONPATH` pollution going on:
```
Traceback (most recent call last):
  File "/nix/store/fm8z6yq209yy8af7f5jbhk530y401w0p-python3.13-wacz-0.5.0/bin/.wacz-wrapped", line 6, in <module>
    from wacz.main import main
  File "/nix/store/nzqprls72maf3sfsw4da8ac5krdwy56i-python3.12-wacz-0.5.0/lib/python3.12/site-packages/wacz/main.py", line 6, in <module>
    from wacz.validate import Validation, OUTDATED_WACZ
  File "/nix/store/nzqprls72maf3sfsw4da8ac5krdwy56i-python3.12-wacz-0.5.0/lib/python3.12/site-packages/wacz/validate.py", line 2, in <module>
    from frictionless import validate
```
My output (after merging nixos-unstable)
```console
$ /nix/store/fm8z6yq209yy8af7f5jbhk530y401w0p-python3.13-wacz-0.5.0/bin/wacz --help
usage: wacz [-h] [-V] {create,validate} ...

WACZ creator

positional arguments:
  {create,validate}
    create           create wacz file
    validate         validate a wacz file

options:
  -h, --help         show this help message and exit
  -V, --version      show program's version number and exit
```
