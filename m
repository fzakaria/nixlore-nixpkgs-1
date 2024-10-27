From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 16:23:59 +0000
Message-ID: <347194.rc1818135008@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1818067768@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1818067768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818135008
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/compat-helpers.sh b/pkgs/development/interpreters/python/compat-helpers.sh

> * Could you move all commits which don't depend on this file up front, **before** introducing it? Since we are likely going to spend the most time reviewing / refining this part, it would be good to get most other stuff "out of the way" already - maybe other changes could already be merged separately anyway.

I'll try applying the suggested changes and splitting the easier-to-review commits into another PR.

> * Over #335110 we were discussing that `xxxArray` variables should ideally be entirely removed from nix code. If we were to follow through on that, which would without a doubt be a breaking change for the python eco-system, would the migration to non-Array-suffixed variables also allow us to avoid the compatibility layers we need here?

As you suggested, the ideal solution to the problem is to drop the `*Array` attributes by renaming `pytestFlagsArray` to `pytestFlags`. Still, renaming the `buildPython*` arguments has proved to be [laborious and painful](https://github.com/NixOS/nixpkgs/pull/324124#issuecomment-2222600010), which I think would be better handled by dedicated PRs.

> * We should **not** add compatibility for "I want to pass spaces in my arguments without structuredAttrs". The offending packages should just be fixed.. by turning structuredAttrs on!

If we could reach a consensus to do so, that would be the most straightforward solution implementation-wise, but it would come at the price of backward incompatibility.
