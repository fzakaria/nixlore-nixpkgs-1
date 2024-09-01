From: "Jatsekku" <Jatsekku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kikit
Date: Sun, 01 Sep 2024 10:35:07 +0000
Message-ID: <325220.c2323277733@nixpkgs.nixlore.dev>
In-Reply-To: <325220@nixpkgs.nixlore.dev>
References: <325220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325220#issuecomment-2323277733
X-GitHub-Login: Jatsekku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that there is still a problem:
```bash
$ nix shell nixpkgs#kikit
error: builder for '/nix/store/z61xja3nbn2y7cpnx0yfif0i12lq4y0d-python3.12-pcbnewtransition-0.4.1.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/build/pcbnewTransition-0.4.1/versioneer.py", line 1480, in get_version
       >     return get_versions()["version"]
       >            ^^^^^^^^^^^^^^
       >   File "/build/pcbnewTransition-0.4.1/versioneer.py", line 1412, in get_versions
       >     cfg = get_config_from_root(root)
       >           ^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/build/pcbnewTransition-0.4.1/versioneer.py", line 342, in get_config_from_root
       >     parser = configparser.SafeConfigParser()
       >              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > AttributeError: module 'configparser' has no attribute 'SafeConfigParser'. Did you mean: 'RawConfigParser'?
       For full logs, run 'nix log /nix/store/z61xja3nbn2y7cpnx0yfif0i12lq4y0d-python3.12-pcbnewtransition-0.4.1.drv'.
error: 1 dependencies of derivation '/nix/store/2kk6j4ihhmfw69j7flf0iamxcs16wax6-kikit-1.5.0.drv' failed to build
```
