From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.eventlet: fix build on darwin
Date: Fri, 07 Mar 2025 09:24:48 +0000
Message-ID: <387665.c2705947449@nixpkgs.nixlore.dev>
In-Reply-To: <387665@nixpkgs.nixlore.dev>
References: <387665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387665#issuecomment-2705947449
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried on an aarch64-darwin:
```
FAILED tests/socket_test.py::test_recv_into_type - ConnectionRefusedError: [Errno 61] ECONNREFUSED
==== 1 failed, 301 passed, 87 skipped, 30 deselected, 8 warnings in 22.75s =====
```

Succeeded on the second attempt.  Maybe I broke it by running another build of eventlet in parallel with an unsandboxed nix installation 🤔
