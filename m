From: "ithinuel" <ithinuel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?`TCLLIBPATH`_does_not_get_passed_to_git=E2=80=99s_gui_tools_(gi?= =?utf-8?q?tk_&_git-gui).?=
Date: Fri, 15 Mar 2024 19:03:55 +0000
Message-ID: <296232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296232
X-GitHub-Login: ithinuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
TCLLIBPATH does not get passed to git’s gui tools (gitk & git-gui).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add the following package to your `nixpkgs`
    ```nix
    { pkgs, lib, tcl, tk }:
    
    tcl.mkTclDerivation rec {
      pname = "awthemes";
      version = "10.4.0";
    
      src = pkgs.fetchzip {
        url = "mirror://sourceforge/tcl-awthemes/awthemes-${version}.zip";
        hash = "sha256-eObNyKgW7KvcRoYy/xmbzkA3ymw3fkywDzoC6gjZM0s=";
      };
    
      buildInputs = [ tcl tk ];
      enableParallelBuilding = true;
    
      postInstall = ''
        mkdir -p $out/lib
        cp -r pkgIndex.tcl $(cat pkgIndex.tcl | grep -o '\w\+.tcl' | uniq -0) i/ $out/lib
      '';
    
      meta = {
        homepage = "https://sourceforge.net/projects/tcl-awthemes/";
        description = "awthemes";
        licenses = with lib.licences; [ zlib libpng ];
        maintainers = with lib.maintainers; [ agbrooks ]; # provisional
      };
    }
    ```
2. include it in your environment along with `gitFull`.
3. You may need to create `~/.Xresources` containing `*TkTheme: awdark`
4. run `git gui`

### Expected behavior
Git GUI should show with a dark interface using the `awdark` theme from the `tcl-awthemes` package.

### Additional context

This is my first attempt a creating a nix package, so I might be doing something terribly wrong.
If so, please educate me.

### Notify maintainers

@agbrooks @primeos @wmertens

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.80, NixOS, 23.11 (Tapir), 23.11.5060.617579a78725`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296232
