From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] ninja: 1.11.1 -> 1.12.1
Date: Mon, 22 Apr 2024 07:21:09 +0000
Message-ID: <303416.r2013945227@nixpkgs.nixlore.dev>
In-Reply-To: <303416@nixpkgs.nixlore.dev>
References: <303416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303416#pullrequestreview-2013945227
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Meson won't build (tested with this PR based on nixpkgs master where meson version is the same as on staging):
```
error: builder for '/nix/store/6qdwjawd7vakslwblggr3yns5xlks584-meson-1.4.0.drv' failed with exit code 1;
       last 10 log lines:
       > patching file 'test cases/rust/18 proc-macro/transitive-proc-macro.rs'
       > applying patch /nix/store/kq5czaf589y55rnwi1i5fbbpbrgk10kd-allow-building-with-ninja-1.12.diff
       > patching file run_project_tests.py
       > Hunk #2 succeeded at 720 (offset -3 lines).
       > patching file run_tests.py
       > patching file unittests/baseplatformtests.py
       > Hunk #1 succeeded at 28 (offset -3 lines).
       > Hunk #2 FAILED at 294.
       > Hunk #3 succeeded at 304 (offset -5 lines).
       > 1 out of 3 hunks FAILED -- saving rejects to file unittests/baseplatformtests.py.rej
       For full logs, run 'nix log /nix/store/6qdwjawd7vakslwblggr3yns5xlks584-meson-1.4.0.drv'.
```
