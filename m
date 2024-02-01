From: "3541" <3541@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Thu, 01 Feb 2024 13:19:10 +0000
Message-ID: <275701.c1921308038@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#issuecomment-1921308038
X-GitHub-Login: 3541
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay. Trying it out again—some things improved, some things still seem off. Repeating my previous experiments we see:
```bash
$ nix develop
$ which python
/nix/store/3fzdclv6v1cnd4z9v52dm5a5hgid8iv5-python3-3.9.18-env/bin/python
$ python -c "import sys; print(sys.prefix, sys.base_prefix)"
/nix/store/3fzdclv6v1cnd4z9v52dm5a5hgid8iv5-python3-3.9.18-env /nix/store/3fzdclv6v1cnd4z9v52dm5a5hgid8iv5-python3-3.9.18-env
$  $(which python) -c  "import sys; print(sys.prefix, sys.base_prefix)"
/nix/store/3fzdclv6v1cnd4z9v52dm5a5hgid8iv5-python3-3.9.18-env /nix/store/3fzdclv6v1cnd4z9v52dm5a5hgid8iv5-python3-3.9.18-env
$ python -c "import virtualenv"                                                                                                                                                      
Traceback (most recent call last):
<succeeds>
$ $(which python) -c "import virtualenv"
<succeeds>
```
The above looks good. The prefixes all match as expected, and the imports succeed.

Things look less good with a virtual environment:
```bash
$ python -m virtualenv .venv --system-site-packages
<snip>
$ .venv/bin/python -c "import sys; print(sys.prefix, sys.base_prefix)"
/nix/store/3fzdclv6v1cnd4z9v52dm5a5hgid8iv5-python3-3.9.18-env /nix/store/3fzdclv6v1cnd4z9v52dm5a5hgid8iv5-python3-3.9.18-env
$ . .venv/bin/activate
$ which python
/Users/aobrien/src/underlying-analysis/.venv/bin/python
$ python -c "import sys; print(sys.prefix, sys.base_prefix)"
/nix/store/3fzdclv6v1cnd4z9v52dm5a5hgid8iv5-python3-3.9.18-env /nix/store/3fzdclv6v1cnd4z9v52dm5a5hgid8iv5-python3-3.9.18-env
$ python -c "import virtualenv"
<succeeds>
$ pip install requests
error: externally-managed-environment

× This environment is externally managed
╰─> This command has been disabled as it tries to modify the immutable
    `/nix/store` filesystem.

    To use Python with Nix and nixpkgs, have a look at the online documentation:
    <https://nixos.org/manual/nixpkgs/stable/#python>.

note: If you believe this is a mistake, please contact your Python installation or OS distribution provider. You can override this, at the risk of breaking your Python installation or OS, by passing --break-system-packages.
hint: See PEP 668 for the detailed specification.
```
Looks like the prefixes with the virtual environment activated are not correct, and this prevents installing anything with Pip.

Edit: Note that I had to hack `doCheck=false` on LLVM to work around #284056. I doubt this affected anything, but just in case...
