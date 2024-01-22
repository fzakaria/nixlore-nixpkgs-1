From: "bohanubis" <bohanubis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gsp for tu117 is not getting loaded linux-firmware issue
Date: Mon, 22 Jan 2024 21:14:13 +0000
Message-ID: <283005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283005
X-GitHub-Login: bohanubis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I found this while I am making this package request https://github.com/NixOS/nixpkgs/issues/280326
and basically 
these images explain everything
![image](https://github.com/NixOS/nixpkgs/assets/77834479/7d195423-c5c4-4441-9d86-9736efff061e)
![image](https://github.com/NixOS/nixpkgs/assets/77834479/7a42d359-a815-4495-b821-d63ff64f37e8)

basically as I said in the oroginal comment: https://github.com/NixOS/nixpkgs/issues/280326#issuecomment-1902063376
I think the problem is that its linking ../tu116/gsp.xz instead of ../tu116/gsp
and since the file system is read only and I am not knowledgable enough I don't really know how to test this theory

### Steps To Reproduce
Steps to reproduce the behavior:
1. have a card that uses that firmware tu117
2. 
```
   boot.kernelParams = [
      "nouveau.config=NvGspRm=1"
      "nouveau.debug=info,VBIOS=info,gsp=debug"
    ];
```
4. journalctl -b 0

### Expected behavior
the firmware should load

### Notify maintainers
@fpletz 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.1, NixOS, 24.05 (Uakari), 24.05.20240121.612f972`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283005
