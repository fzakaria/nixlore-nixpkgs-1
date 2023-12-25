From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.gitea cannot amend top-level ini values
Date: Mon, 25 Dec 2023 00:11:04 +0000
Message-ID: <276577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276577
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Settings for authentication based registration (https://docs.gitea.com/next/usage/authentication#reverse-proxy) are not accessible in the service. `services.gitea.extraConfig` exists, but is amended to the bottom of the ini file, and due to the way that ini files work (because there is no way to end a section) there is no way to add these lines in a way that makes them work.

Note that 

```
      service = {
        DISABLE_REGISTRATION = true;
        ENABLE_REVERSE_PROXY_AUTHENTICATION = true;
        ENABLE_REVERSE_PROXY_AUTO_REGISTRATION = true;
        ENABLE_REVERSE_PROXY_FULL_NAME = true;
        ENABLE_REVERSE_PROXY_EMAIL = true;
      };
```

Does work to enable the feature, but the header keys and how they are understood by gitea are not.

### Steps To Reproduce

N/A

### Expected behavior

Provide an escape hatch.

### Notify maintainers

@srhb  @Ma27 @pyrox0 

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276577
