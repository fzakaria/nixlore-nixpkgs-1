From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Tue, 29 Oct 2024 19:37:27 +0000
Message-ID: <351734.c2445173453@nixpkgs.nixlore.dev>
In-Reply-To: <351734@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#issuecomment-2445173453
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my experience, `pythonImportsCheckHook` is what most Python packages on `master` would stumble upon switching `__structuredAttrs = true`. Fixing `pythonImportsChceckHook` alone would make most packages pass the build.

I don't understand that, yet. Here's what I understand about the challenge with structuredAttrs:
- A nix list of `pythonImportsCheckHook` would be passed as a bash array.
- The bash code doesn't expect that and accesses `$pythonImportsCheckHook` only, which will only ever return the first array element.
- In other cases (flags etc.) this could cause a build failure, but for import checks it would just cause fewer import checks to actually run.

So `pythonImportsCheckHook` is the one that I expect to **not cause any failures** at all, but instead silently do bad.
