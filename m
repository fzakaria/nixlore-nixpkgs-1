From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: mkdocs-windmill
Date: Mon, 12 Aug 2024 17:55:13 +0000
Message-ID: <334193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334193
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Nix is not able to find python package:  mkdocs-windmill

### Steps To Reproduce
```
systemd.services."mkdocs" = {
    serviceConfig.Type = "simple";
    script = ''
      cd /home/kcynk/MkDocs/Notes
      ${pkgs.python312Packages.mkdocs-windmill}/bin/mkdocs serve
       '';
  };
```

```
 (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'mkdocs-windmill' missing

       at /etc/nixos/configuration.nix:134:9:

          133|       cd /home/kcynk/MkDocs/Notes
          134|       ${pkgs.python312Packages.mkdocs-windmill}/bin/mkdocs-windmill serve
             |         ^
          135|       '';

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334193
