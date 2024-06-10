From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hostname being set too late during bootup causes mismatching log metadata.
Date: Mon, 10 Jun 2024 20:47:32 +0000
Message-ID: <318907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318907
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Hostname being unset (resulting in `localhost`) causes issues for logging. Specifically, with journald, the same boot (identified by `_BOOT_ID` (see systemd.journal-fields(7)) has both `_HOSTNAME=localhost` and `_HOSTNAME=<intended hostname>` with the switch happening at the rootfs pivot of the boot.

#### Why does this matter?
This makes filtering by hostname difficult. Even more so, when doing log aggregation from multiple machines, filtering by hostname will yield incomplete results. Instead one must build a pipeline that makes looks up all boot_ids of a hostname and querying all those instead.

### Steps To Reproduce
Steps to reproduce the behavior:
1. boot
2. inspect `journalctl -o cat --output-fields=_BOOT_ID,_HOSTNAME -b`
3. see behavior described above

### Expected behavior
journal contains the the same `_HOSTNAME` as long as it not changed by the user.

Hostname should be generally available, even during early boot(?).

### Screenshots
N/A

### Additional context
I'm filing this as a bug instead of a pull request because I'm not sure if there are any unintended consequences of doing this. Aside from the usual https://xkcd.com/1172/. **Hoping for your input here.**

There's a reference in the docs giving an example of setting the hostname by hand: https://github.com/NixOS/nixpkgs/blob/e2dd4e18cc1c7314e24154331bae07df76eb582f/nixos/modules/system/boot/systemd/initrd.nix#L163 (from 5653209ed95985034bbb43bb63e04190639477a0). Why this was chosen as an example and not just standard behavior, I don't know.

### Notify maintainers

CC/FYI @dasJ , @roberth who added the example/was tagged in the commit.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
╰$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 6.9.3, NixOS, 24.11 (Vicuña), 24.11.20240607.051f920`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.18.2`
- channels(root): `""`
- channels(...): `""`
- nixpkgs: `/nix/store/3dr5pyja36lvvrszhzffww1jwyrx6i09-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318907
