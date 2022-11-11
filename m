From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `environment.etc` cannot accept a directory as `source` with `mode` not equal to `"symlink"`
Date: Fri, 11 Nov 2022 19:24:18 +0000
Message-ID: <200744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200744
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'd like to create a directory in `/etc` by copying the specified path in NixOS configuration. However, 'environment.etc' behaves unexpectedly when specifying `source` as a path to a directory inside `/nix/store` and `mode = "0644"`.

### Steps To Reproduce
Steps to reproduce the behavior:
1.  In `configuration.nix`, add
    ```Nix
    { config, lib, pkgs, ... }:
    {
      environment.etc.foo-hello = {
        mode = "0644";
        source = "${pkgs.hello}";
      };
    }
    ```
2.  Run `nixos-rebuild switch`
3.  See a few lines of warning during activation:
    ```
    Warning: something's wrong at /nix/store/cz6na7w751iv7z78fb9ms8hhvnsd0l8z-setup-etc.pl line 11?.
    ```
4.  Get an empty regular file with mode 0644 in `/etc/foo-hello` instead of a directory.

### Expected behavior
A directory is created in /etc/foo-hello with mode 0644 and content copied from "${pkgs.hello}".

### Screenshots
![Screenshot_20221112_031911](https://user-images.githubusercontent.com/44064051/201414779-4ec00436-5fdf-4850-9759-d91ea9c1bdef.png)
![Screenshot_20221112_031937](https://user-images.githubusercontent.com/44064051/201414804-0c3ceb61-9b5f-46a0-bfe2-7e764e7fbcfe.png)
![Screenshot_20221112_032004](https://user-images.githubusercontent.com/44064051/201414821-bf6a4ac6-7106-4dd5-a183-68c89f3227ff.png)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.122, NixOS, 22.05 (Quokka), 22.05.20220619.5afb1b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - nixpkgs: `/nix/store/1554bc8x8qcppxl8g1airnz357fb7nhs-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200744
