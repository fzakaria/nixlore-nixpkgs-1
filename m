From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ms-vscode.cpptools fails with Error: EROFS: read-only file system, chmod
Date: Mon, 13 May 2024 17:54:44 +0000
Message-ID: <311425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311425
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Open a C++ project in vscode with the `ms-vscode.cpptools` extension installed and see the following in the Extension Host output window:

> 2024-05-13 13:47:33.703 [error] Activating extension ms-vscode.cpptools failed due to an error:
> 2024-05-13 13:47:33.703 [error] Error: EROFS: read-only file system, chmod '/nix/store/3zygrdic6q4wg40lmlb3gbffrgncvdv7-vscode-extensions/share/vscode/extensions/ms-vscode.cpptools/bin/libc.so'

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open a C++ project in vscode with the `cpptools` extension installed
2. Notice how autocompletion etc. features do not activate.
3. Go to the output window and select the Extension Host and you will see the following:

> [error] Error: EROFS: read-only file system, chmod '/nix/store/3zygrdic6q4wg40lmlb3gbffrgncvdv7-vscode-extensions/share/vscode/extensions/ms-vscode.cpptools/bin/libc.so'

### Expected behavior
The extension should work

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/4325700/97eaf129-518a-4520-a6e9-3cf53ddd54e9)

### Additional context
Add any other context about the problem here.

### Notify maintainers

@jraygauthier 
@StarGate01 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.29, NixOS, 24.05 (Uakari), 24.05.20240502.63c3a29`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.0`
 - channels(root): `"nixos"`
 - channels(jkolb): `""`
 - nixpkgs: `/nix/store/p69bcs7ma6ijj8v9xsrg3nq3nn8ryn95-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311425
