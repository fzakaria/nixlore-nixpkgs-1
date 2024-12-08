From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_tribler_7.14.0_=E2=86=92_8.0.6?=
Date: Sun, 08 Dec 2024 14:20:46 +0000
Message-ID: <363228.c2526034077@nixpkgs.nixlore.dev>
In-Reply-To: <363228@nixpkgs.nixlore.dev>
References: <363228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363228#issuecomment-2526034077
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried it myself with [this patch](https://github.com/ISibboI/nixpkgs/commit/009a9e3e02d310a1a6110b2e854922effc5471ca) applied to current stable, but it gives me the following error:
```
$ tribler --help
********************************************************************************
A AttributeError occurred
********************************************************************************
Traceback (most recent call last):
  File "/nix/store/rs1b76w8bb1kwvddk9pgkgik4k2a71dz-tribler-8.0.6/src/run_tribler.py", line 64, in <module>
    from tribler.core.session import Session
  File "/nix/store/rs1b76w8bb1kwvddk9pgkgik4k2a71dz-tribler-8.0.6/src/tribler/core/session.py", line 29, in <module>
    from tribler.core.libtorrent.download_manager.download_manager import DownloadManager
  File "/nix/store/rs1b76w8bb1kwvddk9pgkgik4k2a71dz-tribler-8.0.6/src/tribler/core/libtorrent/download_manager/download_manager.py", line 53, in <module>
    lt.create_ut_metadata_plugin,
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: module 'libtorrent' has no attribute 'create_ut_metadata_plugin'

********************************************************************************
Error while showing a message box: [Errno 2] No such file or directory: 'xmessage'
```
