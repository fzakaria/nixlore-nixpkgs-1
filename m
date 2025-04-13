From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.textual: 2.1.2 -> 3.1.0
Date: Sun, 13 Apr 2025 06:59:21 +0000
Message-ID: <398096.c2799831257@nixpkgs.nixlore.dev>
In-Reply-To: <398096@nixpkgs.nixlore.dev>
References: <398096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398096#issuecomment-2799831257
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `harlequin`, see https://github.com/NixOS/nixpkgs/pull/393988#issuecomment-2762479271:
```console
❯ nix run github:NixOS/nixpkgs/10189aca67b6595de22c3b48f4fba3517694a353#harlequin
...
LanguageDoesNotExist: tree-sitter is available, but no built-in or user-registered language called 'sql'.
Ensure the language is installed (e.g. `pip install tree-sitter-ruby`)
Falling back to plain text.
_GatheringFuture exception was never retrieved
future: <_GatheringFuture finished exception=CancelledError()>
Traceback (most recent call last):
  File "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/lib/python3.12/asyncio/queues.py", line 215, in join
    await self._finished.wait()
  File "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/lib/python3.12/asyncio/locks.py", line 212, in wait
    await fut
asyncio.exceptions.CancelledError
_GatheringFuture exception was never retrieved
future: <_GatheringFuture finished exception=CancelledError()>
Traceback (most recent call last):
  File "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/lib/python3.12/asyncio/queues.py", line 215, in join
    await self._finished.wait()
  File "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/lib/python3.12/asyncio/locks.py", line 212, in wait
    await fut
asyncio.exceptions.CancelledError
```
