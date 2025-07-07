From: "BouleJaune" <BouleJaune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/system.autoUpgrade activation-script part has no logs
Date: Mon, 07 Jul 2025 16:32:06 +0000
Message-ID: <423249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423249
X-GitHub-Login: BouleJaune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

### Problem
When using `system.autoUpgrade` for upgrades, the ``nixos-upgrade`` systemd service created won't log errors found when running the activation-script (this [one](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs))

### Context 
After every rebuild I have a service KO that is shown in my `stderr`, `acme-anapp-nixos.service`, because I use self signed certificates and thus the let's encrypt integration fails (then fallback to setting up self signed certs).

When using `autoUpgrade`, the activation will also have errors and it will return as failed. However there is no logs showing what went wrong at activation (not at build). So I can't know what was the problem.

### Details
```
juil. 07 04:43:25 nixos nixos-upgrade-start[426756]: building the system configuration...
juil. 07 04:43:25 nixos nixos-upgrade-start[426780]: warning: '--update-input' is a deprecated alias for 'flake update' and will be removed in a future version.
juil. 07 04:46:47 nixos nixos-upgrade-start[426756]: warning: error(s) occurred while switching to the new configuration
juil. 07 04:46:47 nixos systemd[1]: nixos-upgrade.service: Main process exited, code=exited, status=1/FAILURE
juil. 07 04:46:47 nixos systemd[1]: nixos-upgrade.service: Failed with result 'exit-code'.
juil. 07 04:46:47 nixos systemd[1]: Failed to start NixOS Upgrade.
juil. 07 04:46:47 nixos systemd[1]: nixos-upgrade.service: Consumed 4min 14.797s CPU time, 4.5G memory peak, 1014M read from disk, 1G written to disk.
```

(truncated to what's useful, fulls log form the `journal -u nixos-upgrade` here : https://pastebin.com/9itgr9Hz )

On a normal `nixos-rebuild switch` I would have the list of failed units and their systemd status outputs, which is this part of the activation script shown in my terminal : 

```rust
    if !failed_units.is_empty() {
        failed_units.sort_by_key(|name| name.to_lowercase());
        eprintln!(
            "warning: the following units failed: {}",
            failed_units.join(", ")
        );
        _ = std::process::Command::new(new_systemd.join("bin/systemctl"))
            .arg("status")
            .arg("--no-pager")
            .arg("--full")
            .args(failed_units)
            .spawn()
            .map(|mut child| child.wait());
```

----

It would be great to have the errors of this script in the journal, or be able to configure a logfile or something.
This would help improve the monitoring of unattended upgrades, which is, to me, quite important knowing how "touchy" unattended upgrades may be and how essential monitoring as a whole is for a server.
 


### Steps to reproduce

- Use `system.autoUpgrade` with a configuration that will build.
- Have a service that will fail at activation time, example `acme-myapp-domaine.service` generated through nginx integration of acme+let's encrypt will always activate and fails (which is annoying on its own).
- See that there won't be any logs about the activation besides ``nixos-upgrade-start: warning: error(s) occurred while switching to the new configuration``

### Expected behaviour

Having logs (journal or option for logfile directly) for the activation script in the systemd service `nixos-upgrade` made with `system.autoUpgrade`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.20250617.36ab78d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager-23.11.tar.gz, unstable"`
 - nixpkgs: `/nix/store/rzpdp2vaaxaddl6gcg4wfyczvcg0yc7f-source

### Notify maintainers

@Artturin @liberodark @Stunkymonkey (last persons who touched the module)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423249
