From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_senpai_0.2.0_=E2=86=92_0.3.0?=
Date: Wed, 27 Dec 2023 03:15:21 +0000
Message-ID: <277026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277026
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: senpai
- Latest released version: 0.3.0

- Current version on the unstable channel: 0.2.0
- Current version on the stable/release channel: 0.2.0

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@malte-v

-----

Note for maintainers: Please tag this issue in your PR.

Has new maintainer
```nix
buildGoModule rec {
  pname = "senpai";
  version = "0.3.0";

  src = fetchFromSourcehut {
    owner = "~delthas";
    repo = "senpai";
    rev = "v${version}";
    sha256 = "sha256-A5kBrJJi+RcSpB0bi2heKzNl5LjdeT9h2Pc9kKXDg1A=";
  };

  # …
}
```
There are issues where the pulled dependencies don’t work with the 1.16 specified version. `senpai = callPackage ../applications/networking/irc/senpai { buildGoModule = buildGo120Module; };` + `substituteInPlace go.mod --replace 'go 1.16' 'go 1.20'` (as well as 19) created a new batch of errors I decided to give up on. I did ask about in on their SourceHut issue tracker: https://todo.sr.ht/~delthas/senpai/141

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277026
