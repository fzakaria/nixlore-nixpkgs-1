From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hedgedoc hardening regresses Sqlite backend
Date: Fri, 12 Jan 2024 21:30:06 +0000
Message-ID: <280588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280588
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The hardening measures of the `hedgedoc` systemd unit taken in https://github.com/NixOS/nixpkgs/pull/244941/commits/a70a3e61d77e64233b12e6ed678fbdf4b694c262 appear to break the service in at least some configurations.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Starting from a `nixpkgs` commit prior to the regressing commit: enable `hedgedoc` and create some content (the configuration of one affected environment can be found in  https://gist.github.com/bgamari/b47127766dbbc4f2536dd290da85efbb)
2. Update to `nixos-23.11`
3. Observe that the service appears to start but the content is missing. The systemd log will contain messages of the form:
```
Jan 12 21:21:32 schildkroete hedgedoc[3152719]: 2024-01-12T21:21:32.548Z info:         64.223.175.94 - - [12/Jan/2024:21:21:32 +0000] "GET /history HTTP/1.1" 200 - "https://edit.smart-cactus.org/" "Mozilla/5.0 (X11; Linux>
Jan 12 21:21:32 schildkroete hedgedoc[3152719]: SequelizeDatabaseError: SQLITE_CANTOPEN: unable to open database file
Jan 12 21:21:32 schildkroete hedgedoc[3152719]:     at Query.formatError (/nix/store/a513dgz9znzvgfjqzp7zyd1yxi6lxfgk-hedgedoc-1.9.9/node_modules/sequelize/lib/dialects/sqlite/query.js:422:16)
Jan 12 21:21:32 schildkroete hedgedoc[3152719]:     at Query._handleQueryResponse (/nix/store/a513dgz9znzvgfjqzp7zyd1yxi6lxfgk-hedgedoc-1.9.9/node_modules/sequelize/lib/dialects/sqlite/query.js:73:18)
Jan 12 21:21:32 schildkroete hedgedoc[3152719]:     at Statement.afterExecute (/nix/store/a513dgz9znzvgfjqzp7zyd1yxi6lxfgk-hedgedoc-1.9.9/node_modules/sequelize/lib/dialects/sqlite/query.js:250:31)
Jan 12 21:21:32 schildkroete hedgedoc[3152719]:     at Statement.replacement (/nix/store/a513dgz9znzvgfjqzp7zyd1yxi6lxfgk-hedgedoc-1.9.9/node_modules/sqlite3/lib/trace.js:25:27)
Jan 12 21:21:35 schildkroete hedgedoc[3152719]: 2024-01-12T21:21:35.361Z info:         64.223.175.94 - - [12/Jan/2024:21:21:35 +0000] "GET /build/79157b10fa84021a381d04676ffbfb27b8e13595ce15c342d0d40801b375f553.woff HTTP/>
```
### Expected behavior
Hedgedoc will continue to operate as expected.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280588
