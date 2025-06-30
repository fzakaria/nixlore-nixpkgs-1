From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nexusmods-app: desktop file is invalid and hidden from menus
Date: Mon, 30 Jun 2025 13:03:41 +0000
Message-ID: <421241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421241
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Reported by @Henry-Hiles: https://github.com/NixOS/nixpkgs/issues/359833#issuecomment-3015764870

Since https://github.com/Nexus-Mods/NexusMods.App/pull/3215 (v0.12.0), the upstream desktop entry added a `TryExec` field with a template value. The template value is not valid and must be replaced by downstream packagers.



### Steps to reproduce

1. Install `nexusmods-app` or `nexusmods-app-unfree`
2. Reboot or re-login
3. Observe it is not found in desktop menus

Or

1. Build `nexusmods-app` or `nexusmods-app-unfree`
2. Inspect `result/share/applications/com.nexusmods.app.desktop`
3. Observe it contains `${INSTALL_TRYEXEC}` template string

### Expected behaviour

Desktop entry should be valid

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250627.30e2e28`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/igmrb3hj6wr27ll3nlgjfaawf5jsjvji-source`

### Notify maintainers

@MattSturgeon @l0b0 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421241
