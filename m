From: "randomnetcat" <randomnetcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tailscale hardening breaks Tailscale SSH
Date: Fri, 03 May 2024 23:31:10 +0000
Message-ID: <308913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308913
X-GitHub-Login: randomnetcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On nixpkgs commit `49050352f602fe87d16ff7b2b6a05b79eb20dc6f`, running Tailscale with Tailscale SSH connected, then trying to connect to it, results in an error: `start failed: pty.Open: open /dev/ptmx: operation not permitted`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable the tailscale node service with `services.tailscale.enable = true;`
2. Run `tailscale up --ssh` (in my case, using a systemd service).
3. Attempt to use Tailscale SSH to access the node (e.g. `ssh root@[tailscale-name]`).
4. Observe that no shell is opened and the connection is closed immediately.

### Expected behavior
A shell opens (if the default SSH behavior is unchanged).

### Additional context
This appears to the result of https://github.com/NixOS/nixpkgs/pull/306241. The underlying patch sets the systemd hardening option `DevicePolicy=strict`, along with an allowlist of devices. This prevents `tailscaled` from accessing `/dev/ptmx`, which is needed to open a PTY for the shell.

### Notify maintainers
@danderson @mbaillie @twitchyliquid64 @jk @mfrw

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05.20240502.4905035`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.0`
 - nixpkgs: `/nix/store/8f3zp3vcd356mfa4007fdcdbwbjxbaxi-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308913
