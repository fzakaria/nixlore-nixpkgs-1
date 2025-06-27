From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] python314: address CVE-2025-4517, CVE-2025-4330, CVE-2025-4138, CVE-2024-12718, CVE-2025-4435
Date: Fri, 27 Jun 2025 14:20:54 +0000
Message-ID: <415331.rc2172155568@nixpkgs.nixlore.dev>
In-Reply-To: <415331.patch.04aba3c8d17f@nixpkgs.nixlore.dev>
References: <415331@nixpkgs.nixlore.dev> <415331.patch.04aba3c8d17f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415331#discussion_r2172155568
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/3.14/CVE-2025-4517.patch b/pkgs/development/interpreters/python/cpython/3.14/CVE-2025-4517.patch
> @@ -0,0 +1,2055 @@
> [...]
> ++
> +         try:
> +             self.assertPathEqual(test_file, ntpath.realpath(test_file_short))
> +         except AssertionError:
> +diff --git a/Lib/test/test_posixpath.py b/Lib/test/test_posixpath.py
> +index f3f9895f529470..c45ce6d3ef7820 100644
> +--- a/Lib/test/test_posixpath.py
> ++++ b/Lib/test/test_posixpath.py

Somewhere in here, I think:

```
3 out of 18 hunks FAILED -- saving rejects to file Lib/test/test_posixpath.py.rej
```
