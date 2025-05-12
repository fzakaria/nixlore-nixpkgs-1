From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eval check not catching certain eval errors
Date: Mon, 12 May 2025 19:01:35 +0000
Message-ID: <397184.c2873688261@nixpkgs.nixlore.dev>
In-Reply-To: <397184@nixpkgs.nixlore.dev>
References: <397184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397184#issuecomment-2873688261
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, I just came up with a pretty simple solution: `nix-instantiate` every `removed` attrpath, if `pkgs ? ${attrpath}` in the after checkout.

So I looked into this a bit. When I turn `enableWarnings` on for `release-attrpaths-superset.nix`, then I get quite a lot of warnings. Those are the reason why warnings are disabled - we don't want to eval them. For example, `androidsdk` only evaluates when you accept the license etc.

Now, an attr could be a regular attr that evaluates fine before, and then become one that we want to ignore. This would hit the same path you are proposing: It would turn up as "removed" and then it would fail eval.

So I don't think this is a generic solution.

---

I thought about this a bit and I think the solution is actually to change, in this case, `fetchFromGitLab`. It needs to emit a **warning** instead of an error. It's a bit counterintuitive, but with the structure we currently have, basically:
- warnings will result in CI failures, because we fail eval with warnings,
- errors (assert + throw) will result in non-evaluation in CI, but errors for the user.

Warnings for CI, errors for users.

We can also write helper functions that do both, depending on whether they are in CI-eval or in user-eval - we sure have some switch for that already (?). If we then have functions named for the context in which they throw, so something like `throwUserIgnoreRelease` or `throwUserFailRelease` or something like that, then we can explicitly state the intent in every case.
