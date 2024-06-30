From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `services.kanidm.serverSettings.db_path` is read-only
Date: Sun, 30 Jun 2024 23:14:54 +0000
Message-ID: <323674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323674
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`services.kanidm.serverSettings.db_path` is read-only

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `services.kanidm.serverSettings.db_path` to a value other than `/var/lib/kanidm`
2. Attempt to switch the configuration

### Expected behavior
The path is accepted and set accordingly

### Additional context
The upstream server [configuration example](https://kanidm.github.io/kanidm/stable/server_configuration.html) (which is linked in `services.kanidm.serverSettings`) contains a custom path (`/data/kanidm.db`), so there is no indication to think this should be set read only.

### Notify maintainers

@erictapen @Flakebi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[gramdalf@aerwiar:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.11 (Vicuña), 24.11.20240531.57610d2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/5jgh89kgmrb687c254wxdac4cj5hqjw8-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323674
