From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 13:32:06 +0000
Message-ID: <417811.c2991666903@nixpkgs.nixlore.dev>
In-Reply-To: <417811@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2991666903
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please follow commit message guidelines for the chromadb commit.

Oops, I forgot it was in the `python3Packages` package set. Will fix next push. It would've been helpful if you'd said explicitly what was wrong with the commit message; that would've saved me a few minutes of confusion.

> ❌ 3 packages failed to build:
> * vectorcode
> * vectorcode.dist
> * vimPlugins.vectorcode-nvim

Looks like we have the same concurrency issues with `test_client.py` too, not just `test_chroma.py`:

```
python3.13-chromadb> =========================== short test summary info ============================
python3.13-chromadb> ERROR chromadb/test/test_client.py::test_ephemeral_client - ValueError: An instance of Chroma already exists for ephemeral with different settings
python3.13-chromadb> !!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
python3.13-chromadb> !!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 1 failures !!!!!!!!!!!!!
python3.13-chromadb> = 221 passed, 12 skipped, 1 xfailed, 108873 warnings, 1 error in 85.79s (0:01:25) =
```

https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/15779335576/job/44480884102#step:6:6881

---

In fact, this makes me question:

> The problem is that a fast enough machine winds up building python 3.12 and python 3.13 versions simultaneously.

Because in this build, _only_ the python 3.13 version is being built; there is no python 3.12 dependency for vectorcode.

This makes me suspect that `--numprocesses=1` should work, at least for `vectorcode.chromadb`. I'm curious what @sarahec was building when they [reproduced](https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2989637766) the concurrency issue _with_ `--numprocesses=1`?

---

I also noticed that some tests are predicated on an `CHROMA_INTEGRATION_TEST_ONLY` environment variable. I wonder if setting this will disable the problematic tests.  
EDIT: this doesn't do what I thought it did.
