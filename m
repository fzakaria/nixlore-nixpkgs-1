From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wrangler
Date: Wed, 30 Oct 2024 06:09:39 +0000
Message-ID: <352287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352287
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Wrangler package has been broken since PR https://github.com/NixOS/nixpkgs/pull/322573

This application should work just fine on all systems and did before the change.
There seem to be multiple issues with it:
- it's not a gui application, but currently depends on x11
- musl is in the dependencies, but is not normally necessary for the build
- patchelf fails on darwin (likely detects some library/binary as elf even though it isn't)

Also, some packages are removed even thought they seem necessary for workers deployment (like typescript).

In general it's a bit of a mess, even for linux-x86.

### Notify maintainers

@seanrmurphy @dezren39 @ryand56 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352287
