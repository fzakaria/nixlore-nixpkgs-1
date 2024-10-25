From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: Deprecate and remove (buildPython* { ... }).override
Date: Fri, 25 Oct 2024 06:52:32 +0000
Message-ID: <333670.c2437019730@nixpkgs.nixlore.dev>
In-Reply-To: <333670@nixpkgs.nixlore.dev>
References: <333670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333670#issuecomment-2437019730
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The override attribute from these lines are provided by callPackage instead of buildPythonPackage

Yes, and when these lines were added my assumption was that `override` always refers to `(callPackage _).override`. However that clearly was never the case since `overridePythonAttrs`, which I treat as a part of the public API, was replacing the `override` attribute. In very particular, `pythonPackagesExtensions = [(py-fi: py-pre: { ${_1} = py-pre.${_1}.overridePythonAttrs _2; })]` should be a "supported" expression, but clearly always has been broken (only now visibly so).
