From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sat, 21 Dec 2024 23:53:06 +0000
Message-ID: <347194.c2558271245@nixpkgs.nixlore.dev>
In-Reply-To: <347194@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#issuecomment-2558271245
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `python3Packages.semver` uses a globbed `disabledTestPaths`.
> 
> I'll implement the `pytest --ignore-glob` you suggest in [#347194 (comment)](https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1823311553) to fix it.

The current `pytestCheckHook` implementation turns out to chek for the existence of each path inside `disabledTestPaths` and throw build-time errors if they doesn't exist, causing the globbed paths to fail.

@wolfgangwalther, should we drop the path existence check or add a new flag for the globs? If the latter, how should we name the new attribute?
