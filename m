From: "rhysmdnz" <rhysmdnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: burpsuite: Get a fully working embedded chromium
Date: Fri, 25 Oct 2024 05:39:23 +0000
Message-ID: <351081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351081
X-GitHub-Login: rhysmdnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently burp runs in a FHSEnv. This is good enough to get it opening and browsing the web in software mode. But features that rely on additional libraries such as hardware acceleration will not work. It's also prone to breaking as chrome changes as seen in (#350961).

We should investigate either providing the full list of chrome deps. This can be seen [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/go/google-chrome/package.nix). Or see if we can swap out the included chrome build with a reference to the chrome binary in nixpkgs.

This is complicated by the current nixpkgs burp derivation running burp just from the jar. This unpacks a copy of the chrome zip from inside the jar. But I'm unsure how or where to.


### Steps To Reproduce
Using hardware acceleration as a test
1. Open burp.
2. Go to the Proxy tab and select Open browser
3. Visit `chrome://gpu` and observe hardware acceleration is disabled

### Expected behavior
Hardware acceleration shows as enabled.

### Notify maintainers

@bennofs 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351081
