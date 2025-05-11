From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [Backport release-24.11] ci: allow running jobs locally
Date: Sun, 11 May 2025 11:21:47 +0000
Message-ID: <406136.c2869774231@nixpkgs.nixlore.dev>
In-Reply-To: <406136@nixpkgs.nixlore.dev>
References: <406136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406136#issuecomment-2869774231
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All looks good, except the job for the nixpkgs-manual. It fails weirdly: https://github.com/wolfgangwalther/nixpkgs/actions/runs/14955192741/job/42009953079?pr=639

It works just fine for me locally.

Seems to be some networking error:

```
  File "/nix/store/b7g7y0dkgbza3wh3nypyz5l6crd6pw7p-python3-3.12.10-env/lib/python3.12/site-packages/aiohttp/client.py", line 707, in _request
    raise ConnectionTimeoutError(
aiohttp.client_exceptions.ConnectionTimeoutError: Connection timeout to host https://www.gnu.org/software/coreutils/manual/html_node/cat-invocation.html
```

I don't see this related to the recent changes.
