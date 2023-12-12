From: "tompurl" <tompurl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makemkv broken after upgrade to 23.11 - "Failed to execute external program 'ccextractor' from location '/usr/local/bin/ccextractor'"
Date: Tue, 12 Dec 2023 01:41:05 +0000
Message-ID: <273687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273687
X-GitHub-Login: tompurl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am using `makemkv` to rip a DVD to a series of mkv files. When I try to do so I get the following error for every file it tries to convert into an MKV:

> ...
> Failed to execute external program 'ccextractor' from location '/usr/local/bin/ccextractor'
> Failed to save title 1 to file /home/tom/Videos/MANNIX_S1_D2/B1_t01.mkv
> ...

This affects both the GUI and command-line versions (makemkvcon) of the app. There is a workaround for the GUI that's not great but no workaround for the command-line version.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open `makemkv' gui on a computer with access to a DVD
  1. For example, why not Season 1, Disc 1 of "Mannix". It's a really cool show.
3. Click on the button to convert the titles on the disc to mkv's.
4. Select the titles that you want using the check boxes and don't unselect any of their respective sub-check boxes.
5. Press the go button.

### Expected behavior
1 MKV to be written to disc for each selected title.

### Screenshots
n/a

### Additional context

There *is* a workaround. When selecting the title checkboxes in the gui expand them and un-select the subtitles checkbox. This works around the issue but is a problem if you need subtitles.

---

Also, I tried fixing this by installing ccextractor but that didn't seem to have any effect.

---

Finally, there is no `/usr/local/bin` in the NixOS world, so it's not like I can just go out and create a symlink there :-)

### Notify maintainers

@titanous

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61-hardened1, NixOS, 23.11 (Tapir), 23.11.1494.b4372c4924d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11"`
 - channels(tom): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273687
