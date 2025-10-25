From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: bring back buildPython*.override
Date: Sat, 25 Oct 2025 05:54:47 +0000
Message-ID: <366593.c3445949323@nixpkgs.nixlore.dev>
In-Reply-To: <366593@nixpkgs.nixlore.dev>
References: <366593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366593#issuecomment-3445949323
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for causing the trouble.

> However, the very first commit of #271762, which this PR unblocked, fixes the eval issue again and was merged soon after.

The first commit of PR #271762 moves `overridePythonAttrs` out of the `passthru` argument of the `(callPackage mk-python-derivation.nix { })` build helper and attach with attrset update instead.

I.e.,

Before:
```nix
nonoverridableBuildPythonPackage {
  passthru = {
    overridePythonAttrs = <the overrider>;
  };
}
```
After:
```nix
nonoverridableBuildPythonPackage {
  passthru = { };
}
// {
  overridePythonAttrs = <the overrider>;
}
```
