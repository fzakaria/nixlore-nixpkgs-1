From: "lucat1" <lucat1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: make the autobpm plugin depend on librosa
Date: Sat, 14 Sep 2024 13:26:05 +0000
Message-ID: <340185.c2350991199@nixpkgs.nixlore.dev>
In-Reply-To: <340185@nixpkgs.nixlore.dev>
References: <340185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340185#issuecomment-2350991199
X-GitHub-Login: lucat1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply.
I've tried compiling the package, and it does fix the `librosa` error, but then I get this error when trying to import (autobmp should compute the BMP of each track on import):
`ModuleNotFoundError: No module named 'resampy'` from `/nix/store/a1zj11i2g7v61i3f880c1dkamkwa1q9z-python3.12-librosa-0.10.2.post1/lib/python3.12/site-packages/librosa/core/audio.py, line 33, in <module>`.
It appears to me that `resampy` should be installed, since it's a depedency of `librosa`, so I don't really understand what's going on there. That said, if I install it manually (by adding it to the nix-shell), I do get yet another different error:
```
  File "/nix/store/qnnn4xrv9gqdqkj9glgmy7299vj3scmh-7l0sjl965b9z7ciz0pki0md683x4d0hv-beets-2.0.0/lib/python3.12/site-packages/beetsplug/autobpm.py", line 49, in imported
    self.calculate_bpm(task.imported_items())
  File "/nix/store/qnnn4xrv9gqdqkj9glgmy7299vj3scmh-7l0sjl965b9z7ciz0pki0md683x4d0hv-beets-2.0.0/lib/python3.12/site-packages/beetsplug/autobpm.py", line 82, in calculate_bpm
    bpm = round(tempo)
          ^^^^^^^^^^^^
TypeError: type numpy.ndarray doesn't define __round__ method
```
For reference, I've run the following commands in my `nixpkgs` fork directory:
```
$ nix-build -A beets beets
/nix/store/7l0sjl965b9z7ciz0pki0md683x4d0hv-beets-2.0.0
$ nix-build -A beets python3Packages.resampy
/nix/store/8z9wsdqyw477l8696fnhxmm0mslja41v-python3.12-resampy-0.4.3
$ nix-shell -p /nix/store/7l0sjl965b9z7ciz0pki0md683x4d0hv-beets-2.0.0 /nix/store/8z9wsdqyw477l8696fnhxmm0mslja41v-python3.12-resampy-0.4.3
```
Do you have any idea what's happening here?
