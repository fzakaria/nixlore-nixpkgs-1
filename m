From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Mon, 28 Oct 2024 08:41:52 +0000
Message-ID: <351734.c2440886170@nixpkgs.nixlore.dev>
In-Reply-To: <351734@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#issuecomment-2440886170
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now we need packages that actually make use of those flags and test them with structuredAttrs and without:

How about adding some packages to the `passthru.tests` of the hooks and checking others manually?

> * `pythonImportsCheck` should be tested carefully with one of the many packages with multiple items set. This would likely fail silently with structuredAttrs on master/staging, testing only the first list item, but would test all of them with this branch.

In my experience, `pythonImportsCheckHook` is what most Python packages on `master` would stumble upon switching `__structuredAttrs = true`. Fixing `pythonImportsChceckHook` alone would make most packages pass the build.
