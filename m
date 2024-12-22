From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 22 Dec 2024 16:32:10 +0000
Message-ID: <347194.c2558511793@nixpkgs.nixlore.dev>
In-Reply-To: <347194@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#issuecomment-2558511793
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current `pytestCheckHook` implementation turns out to chek for the existence of each path inside `disabledTestPaths` and throw build-time errors if they doesn't exist, causing the globbed paths to fail.
> 
> should we drop the path existence check or add a new flag for the globs? If the latter, how should we name the new attribute?

Ah, interesting. How about we change the existence check to only throw an error if no glob is present?

So globbed paths go through unchecked, while unglobbed paths are checked.
