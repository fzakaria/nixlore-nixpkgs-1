From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No thumbnails for .kra (Krita) files
Date: Wed, 07 Feb 2024 14:36:47 +0000
Message-ID: <287003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287003
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On Thunar, with the tumbler thumbnailer, .kra files have no thumbnails.

I assume this also occurs with Nautilus on Gnome.
I think this works fine on dolphin because Krita has KIO integrations.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `programs.thunar.enable = true;`
2. Set `programs.tumbler.enable = true;`
3. Create a `.kra` file in Krita.
4. Look at the file in Thunar

### Expected behavior
`.kra` Files should have thumbnails, just like any other image format.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/31388299/9910abf8-cede-4dea-b236-463c20679c83)

### Additional context
It seems like thumbnails for krita are kinda messy outside of kde.

This [forum post](https://krita-artists.org/t/thumbnails-in-thunar-file-manager/1288) asks the same question, people suggest the solution from this [blog post](https://moritzmolch.com/blog/1749.html).

Unfortunately the blog post's solution no longer works due to too much quoting. Removing the extra quotes fixes the issue.

PSA: You can put test things by putting the file in `$HOME/.local/share/thumbnailers/kra.thumbnailer` and restarting your thumbnailer.

The solution boils down to this in NixOs:
```nix
{ config, pkgs, inputs, ... }: {
  programs.thunar.enable = true;
  services.tumbler.enable = true;
  environment.systemPackages = [
    (
      pkgs.writeTextFile {
        name = "krita-thumbnails";
        text = ''
          [Thumbnailer Entry]
          TryExec=unzip
          Exec=sh -c "${pkgs.unzip}/bin/unzip -p %i preview.png > %o"
          MimeType=application/x-krita;
        '';
        destination = "/share/thumbnailers/kra.thumbnailer";
      }
    )
  ];
}
```
![image](https://github.com/NixOS/nixpkgs/assets/31388299/5b7d33f0-8f3d-4597-974e-c0c22a8674a6)

### Notify maintainers

Krita maintainers: @abbradar @sifmelcara @nek0
Tumbler maintainers: @bobby285271 @romildo @muscaln

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.75, NixOS, 23.11 (Tapir), 23.11.20240131.53fbe41`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/sb3x0gk95v9h285ch8cdqv3gfjp97p1b-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287003
