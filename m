From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] python312Packages.pkginfo: 1.11.1 -> 1.12.0
Date: Wed, 25 Dec 2024 04:10:47 +0000
Message-ID: <366944.c2561595376@nixpkgs.nixlore.dev>
In-Reply-To: <366944@nixpkgs.nixlore.dev>
References: <366944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366944#issuecomment-2561595376
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther I tried to re-create what you saw. And I'm also seeing failures. But, the failures don't really make sense to me in terms of the change I'm proposing here. For example, i'm seeing a failure like this with `ax`:
```
       > =========================== short test summary info ============================
       > FAILED ax/models/torch/tests/test_acquisition.py::AcquisitionTest::test_optimize - TimeoutError: Test took longer than 60 seconds. To see a profiler output, s...
       > FAILED ax/plot/tests/test_contours.py::ContoursTest::test_Contours - TimeoutError: Test took longer than 60 seconds. To see a profiler output, s...
       > === 2 failed, 1089 passed, 5 deselected, 1265 warnings in 1472.69s (0:24:32) ===
```
And, its super unclear to me how upgrading this package would cause another package to experience a timeout while running tests. So, I dunno, I'm at a bit of a loss here.
