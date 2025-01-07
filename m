From: "woodruffw" <woodruffw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `zizmor`: spurious link to/dependency on `openssl`
Date: Tue, 07 Jan 2025 22:30:44 +0000
Message-ID: <371940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371940
X-GitHub-Login: woodruffw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Hi there, `zizmor` maintainer here.

It looks like someone packaged `zizmor` for Nix, but that there's a lingering spurious dependency on `openssl` listed here:

https://github.com/NixOS/nixpkgs/blob/8f3e1f807051e32d8c95cd12b9b421623850a34d/pkgs/by-name/zi/zizmor/package.nix#L24

This should be fully removable, since `zizmor` uses a pure Rust TLS stack for its HTTPS connections.

## Steps To Reproduce

I'm not a Nix user, so I haven't attempted to build this locally. However, my understanding is that the presence of `openssl` in that context means that it's being treated as a dependency.

## Expected behavior

There should be no `openssl` dependency within the `zizmor` Nix specification.

## Screenshots

N/A

## Notify maintainers

CC @Erethon and @LeSuisse as recent non-bot committers to that file 🙂 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371940
