From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: paperless-ngx is broken with uvicorn >0.25
Date: Sun, 24 Mar 2024 20:02:12 +0000
Message-ID: <298719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298719
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running paperless-ngx with a location like `/paperless`, current unstable and master will cause it to break.
See also this upstream issue: https://github.com/paperless-ngx/paperless-ngx/issues/5494

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure paperless to use `/paperless` as location:
  ```Nix
  services.paperless.extraConfig = {
    PAPERLESS_STATIC_URL = "/paperless/static";
    PAPERLESS_FORCE_SCRIPT_NAME = "/paperless";
  };
  ```
2. Try to access `/paperless`

### Expected behavior
The login screen should be shown

### Screenshots
The client is redirected infinitely.

### Additional context
This can be solved by using uvicorn <= 0.25, which doesn't include the [updated `root_path` handling](https://github.com/encode/uvicorn/pull/2213) yet, to match the [upstream `Pipfile.lock`](https://github.com/paperless-ngx/paperless-ngx/blob/dev/Pipfile.lock#L1996-L2006).

### Notify maintainers
@leona-ya

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298719
