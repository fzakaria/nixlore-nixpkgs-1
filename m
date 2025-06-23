From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.strings.hasPrefix: performance of isPath check
Date: Mon, 23 Jun 2025 10:30:09 +0000
Message-ID: <419216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419216
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was profiling the evaluation of a project, and I found that 2% of the time was spent in the `isPath` primop, which was being called from `lib.strings.hasPrefix`. In my profile, this was the most expensive function.

Currently there is a warning if the first argument to `lib.strings.hasPrefix` is a path, so we need to call the `isPath` primop to check this.

This seems like a sensible warning, but the performance cost is unfortunate.

Maybe we could expose a version of this function without the check when we know that the prefix we already know that it won't be a path?

Alternatively maybe we could somehow conditionally disable this check?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419216
