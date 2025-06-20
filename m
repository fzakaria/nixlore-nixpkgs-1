From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 02:39:22 +0000
Message-ID: <417811.c2989637766@nixpkgs.nixlore.dev>
In-Reply-To: <417811@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2989637766
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same failure with `--numprocesses=1`:
```sh
       > =========================== short test summary info ============================
       > FAILED chromadb/test/test_chroma.py::GetAPITest::test_local - ValueError: An instance of Chroma already exists for ephemeral with different settings
       > !!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
       > !!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 1 failures !!!!!!!!!!!!!
       > = 1 failed, 231 passed, 12 skipped, 1 xfailed, 154463 warnings in 107.50s (0:01:47) =
```

The problem is that a fast enough machine winds up building python 3.12 and python 3.13 versions simultaneously.
