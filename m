From: "Yubo-Cao" <Yubo-Cao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Python Playwright with Browser
Date: Fri, 17 Nov 2023 02:22:54 +0000
Message-ID: <268004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268004
X-GitHub-Login: Yubo-Cao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using `playwright` package from `python311Packages`, Playwright could not detect the browser to use in the NixOS, despite being installed.

### Steps To Reproduce
Steps to reproduce the behavior:

```nix
{ pkgs, ... }: {
  home.packages = with pkgs;
    [
      (python311.withPackages (ps:
        with ps; [
          jupyter
          playwright
        ]))
      chromium
    ];
}
```

Afterward, create some notebook file `.ipynb`. Then run `jupyter nbconvert main.ipynb --to webpdf`

Then

```
RuntimeError: No suitable chromium executable found on the system. Please use '--allow-chromium-download' to allow downloading one,or install it using `playwright install chromium`.
```

Obviously `playwright install chromium` won't work on NixOS.

### Expected behavior

I expect the above command to convert `webpdf`

### Notify maintainers

@techknowlogick @yrd @SuperSandro2000 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.11-xanmod1, NixOS, 23.11 (Tapir), 23.11.20231112.e44462d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268004
