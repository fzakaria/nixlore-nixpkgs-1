From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: paraview: crashes because of undefined symbols
Date: Thu, 07 Dec 2023 08:05:35 +0000
Message-ID: <272623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272623
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Paraview from nixos-23.11 crashes on launch with a `undefined symbol: vtknetcdf_strlcat` error

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install paraview in NixOS via `environment.systemPackages`
2. Start it via `paraview`
3. Observe the error

### Expected behavior
No crash

### Additional context
The same behaviour is with `pvpython`, `pvserver` and `pvbatch` binaries. The exact error message is:

```
paraview: symbol lookup error: /nix/store/rnvahf625jy0amh1mrs3p5x5rvfygs01-paraview-5.11.1/bin/../lib/libvtknetcdf-pv5.11.so.1: undefined symbol: vtknetcdf_strlcat
```

### Notify maintainers

@dguibert

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.2, NixOS, 23.11 (Tapir), 23.11.750.7c4c20509c43`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272623
