From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problems trying to automate `cryptsetup-askpass` and ideas for improvement
Date: Sat, 16 Mar 2024 15:30:16 +0000
Message-ID: <296452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296452
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have set-up remote disk unlocking as described [in the wiki](https://nixos.wiki/wiki/Remote_disk_unlocking), and want to create a script that does the SSH connection from my pc and sends the password to the remote server.

However, the way the `cryptsetup-askpass` script is written makes it not easy to automate this and handle corner cases easily.
Here are some ideas for improvements:

### Handle EOF correctly
- PR: #298592

When sending an incorrect password via SSH in a non-interactive way, it goes into a loop asking for the password even though the stdin has reached EOF.

```shell
$ echo my-password | ssh my-remote-server

Pseudo-terminal will not be allocated because stdin is not a terminal.
Passphrase for /dev/disk/by-uuid/{...}: 
Waiting 10 seconds for LUKS to request a passphrase...... - success
Passphrase for /dev/disk/by-uuid/{...}: 
Waiting 10 seconds for LUKS to request a passphrase.... - success
Passphrase for /dev/disk/by-uuid/{...}: 
Waiting 10 seconds for LUKS to request a passphrase.... - success
Passphrase for /dev/disk/by-uuid/{...}: 
Waiting 10 seconds for LUKS to request a passphrase.... - success
Passphrase for /dev/disk/by-uuid/{...}: 
Waiting 10 seconds for LUKS to request a passphrase.... - success
Passphrase for /dev/disk/by-uuid/{...}:
```

I expect the script to detect when there is no more input to read, display an appropriate message and exit.

### Indicate when the password is correct

When sending the correct password via SSH, there is no message sent before the SSH connection is closed (which I assume is when the system stops its in-boot processes to begin its post-boot ones).

```shell
$ echo my-password | ssh my-remote-server

Passphrase for /dev/disk/by-uuid/{...}: 
Waiting 10 seconds for LUKS to request a passphrase......Connection to 192.168.50.100 closed by remote host.
Connection to 192.168.50.100 closed.
```

I expect the script to display a message when the password is found to be correct.

### Indicate when the password is incorrect

When sending an incorrect password via SSH, I can detect that the password was incorrect by seeing that it re-asks for a password for the same device.
However, it would be nice to display a more explicit message indicating that the password was incorrect. Also to avoid confusion with the `- success` that is displayed before.

```shell
$ ssh my-remote-server

Passphrase for /dev/disk/by-uuid/{...}: 
Waiting 10 seconds for LUKS to request a passphrase...... - success
Passphrase for /dev/disk/by-uuid/{...}: 
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.18-hardened1, NixOS, 24.05 (Uakari), 24.05.20240312.0ad13a6`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/k5l01g2zwhysjyl5zjvg5zxnj0lyxpp1-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296452
