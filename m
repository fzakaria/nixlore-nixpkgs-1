From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 11:30:40 +0000
Message-ID: <347194.rc1818067768@nixpkgs.nixlore.dev>
In-Reply-To: <347194.r2397506555@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.r2397506555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818067768
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/compat-helpers.sh b/pkgs/development/interpreters/python/compat-helpers.sh

Some high level thoughts on the `compat-helpers.sh` file:
- Could you move all commits which don't depend on this file up front, **before** introducing it? Since we are likely going to spend the most time reviewing / refining this part, it would be good to get most other stuff "out of the way" already - maybe other changes could already be merged separately anyway.
- Before looking at this in detail, my first thought is immediately: Why do we need this here and do we maybe need better support for some use-cases in `generic/setup.sh`? We should certainly discuss how to improve the generic tools, too.
- Over in #335110 we were discussing that `xxxArray` variables should ideally be entirely removed from nix code. If we were to follow through on that, which would without a doubt be a breaking change for the python eco-system, would the migration to non-`Array`-suffixed variables also allow us to avoid the compatibility layers we need here?
- We should **not** add compatibility for "I want to pass spaces in my arguments without structuredAttrs". The offending packages should just be fixed.. by turning structuredAttrs on!
