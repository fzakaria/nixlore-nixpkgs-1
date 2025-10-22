From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: bring back buildPython*.override
Date: Wed, 22 Oct 2025 13:16:09 +0000
Message-ID: <366593.rc2452069557@nixpkgs.nixlore.dev>
In-Reply-To: <366593.patch.cce0f3f30068@nixpkgs.nixlore.dev>
References: <366593@nixpkgs.nixlore.dev> <366593.patch.cce0f3f30068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366593#discussion_r2452069557
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix

A clarifying comment might be beneficial here?

```suggestion
      # Support overriding `f` itself, e.g. `buildPythonPackage.override {}`
      # Ensure `makeOverridablePythonPackage` is applied to the result
      override = lib.mirrorFunctionArgs f.override (fdrv: makeOverridablePythonPackage (f.override fdrv));
```
