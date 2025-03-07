From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.eventlet: fix build on darwin
Date: Fri, 07 Mar 2025 09:30:26 +0000
Message-ID: <387665.c2705959420@nixpkgs.nixlore.dev>
In-Reply-To: <387665@nixpkgs.nixlore.dev>
References: <387665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387665#issuecomment-2705959420
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Third and fourth run:
```
FAILED tests/event_test.py::test_wait_timeout_ok - assert None
==== 1 failed, 301 passed, 87 skipped, 30 deselected, 8 warnings in 23.70s =====
```

Man, if it will be flaky like this, I'd prefer `doCheck = !isPyPy && !stdenv.isDarwin;` again.
