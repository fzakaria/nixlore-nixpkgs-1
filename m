From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upstream change (or not) discussion: curl-impersonate
Date: Thu, 01 Feb 2024 19:47:50 +0000
Message-ID: <285618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285618
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: curl-impersonate
- Latest released version: 0.5.4 in the original repo / 0.6.0b9 in a fork; corresponds to Chrome 110 → Chrome 120
- Current version on the unstable channel: 0.5.4
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

I am not completely sure; the original upstream https://github.com/lwthiker/curl-impersonate has seen no commits for ≈5 months (nor issue comments from the original maintainer); one of the forks https://github.com/yifeikong/curl-impersonate has its own forks, has seen a commit this week, has merged PRs from three other accounts, and even tags releases.

On the security side, the fork uses curl 8.1.1 with a WIP PR for 8.5.0. 

One thing to note is that the fork is in the process of dropping Firefox impersonation, because upstream curl has dropped NSS support, leaving Firefox approximately the only project using NSS for TLS. The fork does consider investigating how to impersonate NSS using BoringSSL, but I have no idea what are the chances they will seriously try.

Pragmatically, I am not sure how to fix a pretty weird novel warning from gcc, but with forced `-Wno-error` a stupid update seems to work; I am not sure what is the proper approach to naming in this situation.

**Notify maintainers**

@lilyinstarlight @deliciouslytyped 

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285618
