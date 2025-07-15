From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildPythonPackage: default enabledTestPaths = [ "." ]
Date: Tue, 15 Jul 2025 11:57:41 +0000
Message-ID: <425191.c3073320198@nixpkgs.nixlore.dev>
In-Reply-To: <425191@nixpkgs.nixlore.dev>
References: <425191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425191#issuecomment-3073320198
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I see that even if we solve the `null` problem, this would still not solve the "extend the array with new items _takes other items away_ problem", because of the implicit default value involved. So if we remove null, it would still need to be:
>
> ```
> enabledTestPaths = prev.enabledTestPaths or [ "." ] ++ [ my stuff ] 
> ```
>
> Which might not be too bad, but I'm not sure about the practicability. It's certainly unintuitive.

Argh! `<pkg>.overridePythonAttrs` is hard to cope with. We'll need `prev.enabledTestPaths or [ "." ]` unless we add such hack to the already-hacky `makeOverridablePythonPackage`.

`<pkg>.overrideAttrs` should support `prev.enabledTestPaths ++ [ "my stuff" ]` after this change. Maybe I should add some test cases in `tests.overriding`.
