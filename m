From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildPythonPackage: default enabledTestPaths = [ "." ]
Date: Tue, 15 Jul 2025 21:04:24 +0000
Message-ID: <425191.rc2208676011@nixpkgs.nixlore.dev>
In-Reply-To: <425191.rc2207147158@nixpkgs.nixlore.dev>
References: <425191@nixpkgs.nixlore.dev> <425191.rc2207147158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425191#discussion_r2208676011
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1319,6 +1319,7 @@ Adding `pytest` is not required, since it is included with `pytestCheckHook`.
>  `enabledTestPaths` and `disabledTestPaths`
>  
>  :   To specify path globs (files or directories) or test items.
> +:   As `pytest` find tests in the current working directory by default, `enabledTestPaths` defaults to `[ "." ]` to simplify overriding.

1. I don't think the [definition list](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#definition-lists) syntax is correct:


```suggestion
    As `pytest` find tests in the current working directory by default, `enabledTestPaths` defaults to `[ "." ]` to simplify overriding.
```

?

---

2. I agree with @wolfgangwalther; no need to explain _why_ here, just document the behaviour:


```suggestion
    `enabledTestPaths` defaults to `[ "." ]`.
```
