From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: arm-embedded
Date: Thu, 15 May 2025 17:03:34 +0000
Message-ID: <407402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407402
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

So I wanted to do some development on an arm based chip and the thing would misbehave all the time.

I was using stdenv from `pkgs.pkgsCross.arm-embedded`
Apparently, it couldn't find the implementations for systemcalls in newlib so the code would just compile with warnings and trap each time a syscall is made.

The unexpected solution to my problem was to use stdenv from `pkgs.gcc-arm-embedded`.

In all honesty, I believe this is the kind of thing I shouldn't have to guess. Like there should be somewhere I can look that up, and it just works. I don't even know who to actually ping for this, so I'm pinging the maintainer of `gcc-arm-embedded`. 

I spend half a day reading assembly code trying to understand what was wrong here just to end up at some stupid misunderstanding that wouldn't exist with a better doc. So, I ask for some understanding if this issue looks a lot like a rant.

### Proposed solution

```markdown
I do believe that `pkgs.pkgsCross.arm-embedded` and `pkgs.gcc-arm-embedded` should be the same, but the fixing needs to be done at `pkgs.pkgsCross.arm-embedded`.

The faster solution would be to have a NixOS wiki page that presents the information that we should probably use `pkgs.pkgsCross.arm-embedded` if we don't want the result to be buggy.
```

### Notify maintainers


@prusnak @prtzl 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/407402
