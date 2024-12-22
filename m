From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 22 Dec 2024 17:16:21 +0000
Message-ID: <347194.c2558524940@nixpkgs.nixlore.dev>
In-Reply-To: <347194@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#issuecomment-2558524940
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, it's challenging to differentiate globbed paths from unglobbed ones. Formally speaking, we are trying to detect if a glob matches and only matchs a path identical to itself when an infinite set of paths is tried.

Uhm, I thought we'd just check whether a literal `*` is present in the test path? If yes, then pytest will glob for it. If no, then we check existence.
