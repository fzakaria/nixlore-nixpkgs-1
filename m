From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Wed, 18 Dec 2024 18:16:17 +0000
Message-ID: <347194.rc1890654804@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1865435395@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1865435395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1890654804
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/compat-helpers.sh b/pkgs/development/interpreters/python/compat-helpers.sh

With https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1823311553 we don't need to break disabledTestPaths - it will still support globs, but via pytest.

disabledTests doesn't use bash expansion - because it's not possible to use it sensible. Bash doesn't know about test names, so can't expand them anyway. We don't have any cases in nixpkgs that would break, IIRC.
