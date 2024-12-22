From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 22 Dec 2024 17:27:46 +0000
Message-ID: <347194.c2558528642@nixpkgs.nixlore.dev>
In-Reply-To: <347194@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#issuecomment-2558528642
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uhm, I thought we'd just check whether a literal `*` is present in the test path? If yes, then pytest will glob for it. If no, then we check existence.

This implementation would assume:
1. Users would only use `*` in the globs.
2. The paths to ignore must not contain `*`, `?`, `[` or `]`, or the user will be forced to escape it with `[<char>]` and fail the path existence check.
