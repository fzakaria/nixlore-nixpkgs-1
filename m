From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LibreOffice: Doesn't detect JRE runtime when trying to run Base or install extensions
Date: Wed, 25 Sep 2024 18:24:37 +0000
Message-ID: <344494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344494
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
LibreOffice not detecting JRE runtime when `jre_minimal` isn't installed, even though a JRE version should be installed by default? (https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/libreoffice/default.nix#L180), when uninstalling `jre_minimal` a bunch of weirdness happens as well as explained in additional context.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install LibreOffice(-fresh in this case).
2. Try to open LibreOffice Base or install an extension.
3. See error.

### Expected behavior
LibreOffice to detect JRE is installed and run as normal

### Screenshots
![Screenshot from 2024-09-25 14-00-10](https://github.com/user-attachments/assets/fd77ed08-b855-4b1a-a87a-e6afff96f59f)
![Screenshot from 2024-09-25 14-02-11](https://github.com/user-attachments/assets/784f2476-4ce6-4476-887c-dcb7a3839ca5)
![Screenshot from 2024-09-25 14-04-20](https://github.com/user-attachments/assets/65fed42d-c185-42be-98c8-41976b202232)
![Screenshot from 2024-09-25 14-05-04](https://github.com/user-attachments/assets/ab2dca6f-1d26-45c1-89f2-45a0ecc8c6a9)
![Screenshot from 2024-09-25 14-05-11](https://github.com/user-attachments/assets/d6d3b0fd-37fa-455f-9262-8a3aed661cec)

### Additional context
The behavior is very strange, as if you install, the `jre_minimal` the issues stop. Even when you uninstall the package, the issue continues to not pop up even though it theoretically should since the thing fixing it (jre_minimal being installed) has been uninstalled. In this case, extensions seemingly install fine (but don't work in my case) and LibreOffice Base crashes instead of popping up an error in both cases of `jre_minimal` being installed on your system and it not being installed. The only way to reproduce the original issue again of LibreOffice not detecting the JRE is removing the `~/.config/libreoffice/` folder.
Related: https://discourse.nixos.org/t/jre-required-for-libre-base/45036

### Notify maintainers
@7c6f434c

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0, NixOS, 24.11 (Vicuna), 24.11.20240921.9357f4f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.0pre20240920_ca3fc169`
 - nixpkgs: `/nix/store/y6205wq8hxvpqvl8l9d1n9xah01kg0lq-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344494
