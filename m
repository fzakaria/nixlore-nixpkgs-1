From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `regreet` crashing before launch: couldn't create log file '/var/log/regreet/log': Permission denied
Date: Mon, 29 Jan 2024 01:13:33 +0000
Message-ID: <284650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284650
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
i was just trying `regreet` but found it crash before launch

### Steps To Reproduce
Steps to reproduce the behavior:
1. rebuild to enable regreet

    ```nix
    {
      programs.regreet.enable = true;
      services.greetd = {
        enable = true;
        settings = rec {
          initial_session = {
            user = "kiara";
            command = "${pkgs.greetd.regreet}/bin/regreet";
          };
          default_session = initial_session;
        };
      };
    }
    ```

2. reboot
3. find crash with message `couldn't create log file '/var/log/regreet/log': Permission denied`

### Expected behavior
no crash

### Screenshots
-

### Additional context
this could also relate to the recent PR #257719

### Notify maintainers

@fufexan @CardboardTurkey

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.1-zen1, NixOS, 24.05 (Uakari), 24.05.20240123.b43bb23`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(kiara): `"home-manager"`
 - channels(root): `""`
 - nixpkgs: `/nix/store/j8j4iznlj9dinlnyaziayfhgyq6z1fcq-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284650
