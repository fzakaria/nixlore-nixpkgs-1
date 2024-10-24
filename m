From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/octoprint: Default configuration disables IPv6
Date: Thu, 24 Oct 2024 19:12:04 +0000
Message-ID: <351001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351001
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The NixOS module for Octoprint disables IPv6 access to the web UI by default.

### Steps To Reproduce

1. `services.octoprint.enable = true;`
2. Connect to web UI using IPv4 (works)
3. Connect to web UI using IPv6 (broken)

### Expected behavior
Connections over IPv4 and IPv6 should both be enabled by default.

### Additional context

The default Octoprint config value for `server.host` used to be `0.0.0.0`, but it changed in Octoprint/Octoprint@085424f192d3b72b69375bf15ac6d9d78481f185 to be unset by default, which triggers some autodetection logic for IPv6 support. The NixOS module forces `server.host` to be configured via `services.octoprint.host`, which defaults to `0.0.0.0` and cannot be unset.

I suggest making `services.octoprint.host` nullable and changing the default value to `null`.

### Notify maintainers

@Stunkymonkey 

### Metadata

```console
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05.20240725.a1cc729`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351001
