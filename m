From: "ShubhranshuSanjeev" <ShubhranshuSanjeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ncurses-6.5: Build failure - ERROR: noBrokenSymlinks
Date: Fri, 07 Mar 2025 13:40:26 +0000
Message-ID: <387912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387912
X-GitHub-Login: ShubhranshuSanjeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Build for package `ncurses` is failing when building from `nixpkgs-unstable`. In my case, I was actually using a flake with `libtinfo` & that is how I encountered this issue.

### Steps to reproduce

You can try the following flake

```
{
  inputs = {
    utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };
  outputs = { self, nixpkgs, utils }: utils.lib.eachDefaultSystem (system:
    let
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShell = pkgs.mkShell {
        buildInputs = with pkgs; [
          libtinfo
        ];
      };
    }
  );
}
```

### Expected behaviour

Should have just built the package

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/yc5wmiiidg9976id1r9xa0w3dg2n8298-ncurses-6.5.drv' failed with exit code 1;
       last 25 log lines:
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/wattr_set.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/cbreak_sp.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/set_current_field.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/mvwaddnstr.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/waddchnstr.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/color_set.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/free_menu.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/wechochar.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/winnwstr.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/reset_shell_mode_sp.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/TYPE_INTEGER.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/inwstr.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/box_set.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/UP.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/flushinp.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/wvline_set.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/bkgrnd.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/instr.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/overlay.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/set_field_buffer.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/del_curterm_sp.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > rewriting symlink /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man/share/man/man3/wattroff.3x.gz to be relative to /nix/store/1fpgz5m78zmd6hgdccmgsinx43rrd0k5-ncurses-6.5-man
       > ERROR: noBrokenSymlinks: the symlink /nix/store/h89kbxsqbs80rsj5bz9b2k6v73m7lnjy-ncurses-6.5-dev/lib/pkgconfig/tic.pc points to a missing target: /nix/store/h89kbxsqbs80rsj5bz9b2k6v73m7lnjy-ncurses-6.5-dev/lib/pkgconfig/ncurses.pc
       > ERROR: noBrokenSymlinks: the symlink /nix/store/h89kbxsqbs80rsj5bz9b2k6v73m7lnjy-ncurses-6.5-dev/lib/pkgconfig/tinfo.pc points to a missing target: /nix/store/h89kbxsqbs80rsj5bz9b2k6v73m7lnjy-ncurses-6.5-dev/lib/pkgconfig/ncurses.pc
       > ERROR: noBrokenSymlinks: found 2 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/yc5wmiiidg9976id1r9xa0w3dg2n8298-ncurses-6.5.drv'.
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05beta763342.10069ef4cf86`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos, unstable"`
 - channels(user1): `"home-manager-23.05.tar.gz"`
 - nixpkgs: `/home/shubhranshu_s/.nix-defexpr/channels/nixpkgs
```

### Notify maintainers

NA

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387912
