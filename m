From: "illode" <illode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS SSH decryption with boot.zfs.extraPools is worse with systemd initrd than with scripted intird
Date: Sat, 24 Feb 2024 19:45:19 +0000
Message-ID: <291223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291223
X-GitHub-Login: illode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using the scripted initrd, one can run `zpool import -a; zfs load-key -a && killall zfs` over SSH to decrypt _all_ pools (not just root) and make the boot process to continue ([wiki](https://nixos.wiki/wiki/ZFS#Remote_unlock)).

When using the systemd initrd, this doesn't work, and there is no clean replacement that I could find / think of. Non-root pools have to be decrypted using `zfs-load key`, then `systemd-tty-ask-passsword-agent` needs to be run for the root pools.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add additional pools to `boot.zfs.extraPools`
2. Use the systemd initrd
3. Attempt to decrypt over SSH

### Expected behavior
All available pools can be painlessly imported & decrypted at boot time over SSH.

### Additional context
Running `systemd-tty-ask-password-agent` will allow the boot to continue, but the SSH server shuts down before the prompt for the remaining pools appears, so the boot process gets stuck waiting for decryption credentials for the `extraPools`.

Using the old command will:
1. Complain that the `killall`  command can't be found. Easy fix, but adding it still doesn't fix anything.
2. Leave the `systemd-tty-ask-passsword-agent` prompt waiting, so`systemd-tty-ask-password-agent` has to be run after unlocking everything anyways.
3. Cause the boot to fail. Since everything was already decrypted, `zfs load-key` will complain `Key load error: Key already loaded for <poolname>`, which makes `systemd-tty-ask-password-agent` error, which makes the decryption systemd unit fail, which stops the boot process.

Running `zpool import -a && zfs load-key -L prompt <extrapool1> <extrapool2>` then `systemd-tty-ask-password-agent` works, but is really clunky + makes it so the command varies per machine.

My (hopefully) temporary workaround is this cumbersome script which loads the keys for all encryption roots _except_ the one `systemd-ask-password` is trying to decrypt. It also only works if there's a single root pool, and needs grep.
```bash
set -eu
zpool import -a || true
PRIMARY_POOL="$(systemd-tty-ask-password-agent --list | cut -f 4 -d " " | cut -f 1 -d ':')"
ENCROOT_LIST="$(zfs list -H -t filesystem -o encroot | grep -v "$PRIMARY_POOL" | sort | uniq)"
[[ -n $ENCROOT_LIST ]] && zfs load-key -L prompt $(echo "$ENCROOT_LIST" | tr "\n" " ")
systemd-tty-ask-password-agent --query
```
### Notify maintainers
@ElvishJerricco

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291223
