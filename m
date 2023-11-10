From: "winny-" <winny-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix run nixpkgs#kmail fails to launch -- The Email program encountered a fatal error and will terminate now. The error was: Unable to obtain agent type ''.
Date: Fri, 10 Nov 2023 01:50:08 +0000
Message-ID: <266565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266565
X-GitHub-Login: winny-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Testing out kmail - cannot do so because kmail does not appear to pull in necessary runtime dependencies.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up NixOS, do not add anything related to akonadi to your system.environmentPackages.
2. run `nix run nixpkgs#kmail`
3. Observe this fatal error:
```
The Email program encountered a fatal error and will terminate now.
The error was:
Unable to obtain agent type ''.
```
### Expected behavior
kmail pulls in necessary dependencies and launches gracefully.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/3893828/d6a2cd91-23c2-413b-8917-767f417523e8)

### Additional context
See:
- #102167 (same error message, seems unrelated)
- https://discourse.nixos.org/t/kde-on-nixos-issues/14871/7 (More perspectives on this bug)

### Notify maintainers

@ttuegel @vandenoever @nyanloutre

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
winston@icarus ~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.20230927.e3f57c8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/store/x87x8b1dfvmzwgapjqphkgw27am77b37-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266565
