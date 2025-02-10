From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.picologging: fix build; python313Packages.psycopg: 3.2.3 -> 3.2.4 ; litestar: build for all python version
Date: Mon, 10 Feb 2025 08:33:13 +0000
Message-ID: <374977.rc1948589271@nixpkgs.nixlore.dev>
In-Reply-To: <374977.patch.27490dc932ac@nixpkgs.nixlore.dev>
References: <374977@nixpkgs.nixlore.dev> <374977.patch.27490dc932ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374977#discussion_r1948589271
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/picologging/default.nix b/pkgs/development/python-modules/picologging/default.nix

Please, add `__darwinAllowLocalNetworking` as it fails on darwin with:
```
=========================== short test summary info ============================
FAILED tests/unit/test_sockethandler.py::test_sockethandler - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/unit/test_sockethandler.py::test_datagramhandler - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
============ 2 failed, 260 passed, 1 skipped, 198 warnings in 6.39s ============
