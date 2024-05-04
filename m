From: "sedbytes" <sedbytes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vivaldi could not find the Qt platform plugin "xcb" in ""
Date: Sat, 04 May 2024 15:16:48 +0000
Message-ID: <309056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309056
X-GitHub-Login: sedbytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When trying to run vivaldi  6.6.3271.61 stable on the nixos 'unstable' channel, I get the following error: 

```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

[0504/204138.752892:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0504/204138.753036:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0504/204138.753600:ERROR:process_memory_range.cc(75)] read out of range
fish: Job 1, 'vivaldi' terminated by signal SIGABRT (Abort)

```
This happens on both X & Wayland.

### Steps To Reproduce

1. Install vivaldi by adding inside `configuration.nix`
2. Run it on the command line
3. Witness error

### Expected behavior

Expect the application to run normally & not exit as before launching.

### Screenshots

N/A

### Additional context

Similar issue in another program: https://github.com/NixOS/nixpkgs/issues/301819

### Notify maintainers

@otwieracz @badmutex

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.29, NixOS, 24.05 (Uakari), 24.05.20240502.63c3a29`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/p69bcs7ma6ijj8v9xsrg3nq3nn8ryn95-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309056
