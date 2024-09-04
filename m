From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mainsail service: fail to upload large gcode files
Date: Wed, 04 Sep 2024 06:48:08 +0000
Message-ID: <339447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339447
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using the mainsail NixOS service, uploading gcode files larger than ~10MB fails. As gcode files are often larger than this, the service should set `client_max_body_size` in nginx.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `services.mainsail.enable = true;` (and enable moonraker, klipper etc. for controlling the 3D printer)
2. Try to upload a gcode file that is larger than 10MB and it fails to upload.

### Expected behavior
Gcode files up to some reasonable limit should not fail to upload. Note that because gcode files can include preview images, they may be much larger than 10MB.

### Additional context
To mitigate the bug, I used the following configuration

```nix
  services.mainsail = {
    enable = true;
    nginx.extraConfig = ''
      client_max_body_size 1000m;
    '';
  };
```

### Notify maintainers

@lovesegfault 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.11 (Vicuna), 24.11.20240721.68c9ed8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/afawjm6nv8m5aagkcqxlxgrr5qpyh6cm-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339447
