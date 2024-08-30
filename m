From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nesting: init at 0.3.0
Date: Fri, 30 Aug 2024 03:23:21 +0000
Message-ID: <338281.c2319893368@nixpkgs.nixlore.dev>
In-Reply-To: <338281@nixpkgs.nixlore.dev>
References: <338281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338281#issuecomment-2319893368
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer `apple_sdk` versions in Nix might be waiting on this refactor?

https://github.com/NixOS/nixpkgs/issues/242666#issuecomment-2282854347

---

To summarize, this package will need the following to work on Darwin:

1. A newer `nesting` version to get a newer version of gvisor (prevents Go files from being excluded which resulted in no binary).
2. A newer `apple_sdk` version (should have at least Xcode 13, but newer would be preferred).

Neither exist yet. Once they do, however, we can update the package definition and potentially move this PR out of draft.

---

Edit: PR tracking for the `apple_sdk` refactor.

https://nixpk.gs/pr-tracker.html?pr=346043
