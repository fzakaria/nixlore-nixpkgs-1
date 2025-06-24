From: "tecosaur" <tecosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/immich-machine-learning: huggingface-hub permissions error
Date: Tue, 24 Jun 2025 13:49:24 +0000
Message-ID: <418799.c3000580361@nixpkgs.nixlore.dev>
In-Reply-To: <418799@nixpkgs.nixlore.dev>
References: <418799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418799#issuecomment-3000580361
X-GitHub-Login: tecosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just tried running `<nix envvars> strace -ffttTo runuser -u immich <immich machine learning cmd>`, and just grepping the strace files for `EPERM` I see two things come up a bunch:
```
mkdir("/var/empty/.cache", 0777) = -1 EPERM (Operation not permitted) <0.000012>
```
and
```
mkdir("/var/empty/.config", 0777) = -1 EPERM (Operation not permitted) <0.000007>
```
Looking at the logs more:
```
[2025-06-24 13:21:06 +0000] [258884] [ERROR] Exception in ASGI application
Traceback (most recent call last):
  File "/nix/store/bd6mggnl9i9i0cisbmxnz71z8mkzsfdk-python3.12-uvicorn-0.34.0/lib/python3.12/site-packages/uvicorn/protocols/http/httptools_impl.py", line 409, in run_asgi
    result = await app(  # type: ignore[func-returns-value]
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  ...
  File "/nix/store/gn26zyfipl6js5dyczyyilkkmwl5pinb-python3.12-huggingface-hub-0.32.3/lib/python3.12/site-packages/huggingface_hub/file_download.py", line 627, in xet_get
    download_files(
RuntimeError: Data processing error: I/O error: Operation not permitted (os error 1)
```
It seems like process `258884` may be the one that threw this error, and grepping all of the strace files for `file_download.py` I can see that only appears in `258884` and `258883`.

Looking at the strace for `258884` for `EPERM`/`ENOENT` I see that `/var/empty` comes up quite a bit, making me wonder if this could have something to do with the `immich` user's home directory being `/var/empty`?

To test this I added
```nix
  users.users.immich = {
    home = "/var/lib/immich";
    createHome = true;
  };
```
With this change, it now seems to work, with 1.7GB downloaded into `/var/lib/immich/.cache/huggingface`.
