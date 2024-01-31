From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: androidenv.emulateApp: Could not connect to proxy
Date: Wed, 31 Jan 2024 12:37:06 +0000
Message-ID: <285263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285263
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using the androidenv.emulateApp function I can't set an http proxy, neither via the gui nor via `androidEmulatorFlags = "-http-proxy http://127.0.0.1:8080"`.

There is a corrosponding log entry: 
```
DEBUG   | setting up http proxy: proxy= port=8080
proxy_resolve_server: can't resolve proxy server name ''
WARNING | Could not connect to proxy at :8080: No such file or directory !
WARNING | Proxy will be ignored !
```

### Steps To Reproduce
Steps to reproduce the behavior:
```
with import (builtins.fetchGit {
  url = "https://github.com/nixos/nixpkgs.git";
  rev = "5b5e6f990070ec0c5c343ff9160554866ecd23c2";
}) {
  config.android_sdk.accept_license = true;
  config.allowUnfree = true;
};
  androidenv.emulateApp {
    name = "emulator";
    abiVersion = "x86_64";
    androidEmulatorFlags = "-http-proxy http://127.0.0.1:8080 -debug-proxy";
  }
```

### Expected behavior
The http proxy should work when setting it to a valid ip/port

### Screenshots
Proxy settings can be found here.
![image](https://github.com/NixOS/nixpkgs/assets/110117466/ed4f75d0-b28d-4b0e-a04b-96b8a788ed30)


### Additional context
Add any other context about the problem here.

### Notify maintainers

@hadilq 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 23.05 (Stoat), 23.05.20240103.70bdade`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/etc/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285263
