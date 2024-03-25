From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add `glog` back as a dependency for `opencv`
Date: Mon, 25 Mar 2024 12:50:12 +0000
Message-ID: <298916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298916
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

According to [this page](https://docs.opencv.org/4.x/db/db8/tutorial_sfm_installation.html), `glog` is a required dependency for the `sfm` module of `opencv`. It seems, that it used to be included in older versions of `opencv` in nixpkgs, but then it was removed in #119193 due to some ~build~ version compatibility problems.

Without this dependency, `python -c "import cv2.sfm"` fails. I tried re-adding `glog` to the `buildInputs` and the build succeeded for me and with that dependency `import cv2.sfm` works as expected. Let's try adding this dependency back in? Also, we should probably include `import cv2.sfm` as a test so that this regression doesn't happen again?

### Notify maintainers

@tfmoraes
@basvandijk

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298916
