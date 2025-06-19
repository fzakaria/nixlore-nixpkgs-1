From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Thu, 19 Jun 2025 12:11:23 +0000
Message-ID: <417811.c2987864344@nixpkgs.nixlore.dev>
In-Reply-To: <417811@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2987864344
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3 packages failed to build:

[Looks like](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/15757404609/job/44415812503#step:6:4797) this is the same concurrency issue on linux:

> ``python3.13-chromadb> FAILED chromadb/test/test_chroma.py::GetAPITest::test_local - ValueError: An instance of Chroma already exists for ephemeral with different settings``

EDIT: could be related to this warning from pytest-asyncio:

```
warnings.warn(PytestDeprecationWarning(_DEFAULT_FIXTURE_LOOP_SCOPE_UNSET))
initialized: 8/16 workers/nix/store/s5cniaycr9mpvgr76q2q3775ardwgf4v-python3.13-pytest-asyncio-0.26.0/lib/python3.13/site-packages/pytest_asyncio/plugin.py:217:
PytestDeprecationWarning: The configuration option "asyncio_default_fixture_loop_scope" is unset.
The event loop scope for asynchronous fixtures will default to the fixture caching scope. Future versions of pytest-asyncio will default the loop scope for asynchronous fixtures to function scope. Set the default fixture loop scope explicitly in order to avoid unexpected behavior in the future.
Valid fixture loop scopes are: "function", "class", "module", "package", "session"
```

?
