From: "yanns" <yanns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vscode
Date: Wed, 14 Feb 2024 18:07:18 +0000
Message-ID: <288838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288838
X-GitHub-Login: yanns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
I want to install vscode with the following configuration
```
programs.vscode = {
    package = pkgs.vscodium;
}
```

and the installation is failing with:

```
error: collision between `/nix/store/5fcw0rdmqczarh16k0lzhyzks9vx7529-vscodium-1.85.2.24019/lib/vscode/LICENSES.chromium.html' and `/nix/store/k5ywwrx88xls06dklq2alvfaz7vdii68-vscode-1.86.1/lib/vscode/LICENSES.chromium.html'
```

### Additional context

It's only failing on linux. On mac, it works.

### Notify maintainers

@eadwu @synthetica @amaxine @bobby285271 @Enzime

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.3-413.asahi.fc39.aarch64+16k, Fedora Linux Asahi Remix, 39 (Thirty Nine), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/j4zjf3ph0lr39sg02zl0mk4vpf059r0z-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288838
