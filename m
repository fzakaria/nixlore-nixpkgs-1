From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dialect lacks TLS support, cannot translate
Date: Tue, 30 Jan 2024 20:52:20 +0000
Message-ID: <285091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285091
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Translation fails using any of the available providers, thus rendering it useless:
- Google API as per below
- LibreTranslate API immediately shows a full-window error as per screenshot
- Lingva API immediately shows a full-window error as per screenshot

### Steps To Reproduce
Steps to reproduce the behavior:
1. 
```
$ dialect
(dialect:49725): Adwaita-WARNING **: 21:33:02.867: Using GtkSettings:gtk-application-prefer-dark-theme with libadwaita is unsupported. Please use AdwStyleManager:color-scheme instead.
```
3. translate anything
4. 
```
ERROR:root:Response has failed: TLS support is not available
```

### Expected behavior
I expect a translator to be able to translate.

### Screenshots
![Google API](https://github.com/NixOS/nixpkgs/assets/91517496/d623f8f9-0e03-4328-8c73-c797e99a1e9d)
![LibreTranslate API](https://github.com/NixOS/nixpkgs/assets/91517496/863cdcd3-96dc-4f80-a546-b39a1a7352df)
![Lingva API](https://github.com/NixOS/nixpkgs/assets/91517496/77913b63-ebf6-4506-834b-7c2ead3b3729)

### Additional context
https://github.com/dialect-app/dialect/releases/tag/2.2.0 is also available.

### Notify maintainers
@linsui 

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.74, NixOS, 24.05 (Uakari), 24.05pre574351.612f97239e2c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285091
