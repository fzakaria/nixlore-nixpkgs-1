From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qemu-ga can't change password from host request
Date: Sat, 11 Jan 2025 17:07:34 +0000
Message-ID: <372984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372984
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
`qemu-ga` can't change guest password from host request
```bash
❯ sudo virsh qemu-agent-command nixos '{ "execute": "guest-set-user-password",
      "arguments": { "crypted": false,
                     "username": "root",
                     "password": "MTIzNA==" } }'
 error: internal error: unable to execute QEMU agent command 'guest-set-user-password': child process has failed to set user password: failed to exec 'chpasswd': No such file or directory
 ```
## Steps to reproduce

Steps to reproduce the behavior:

1. Install NixOS vm using qemu/kvm
2. Run on host (`1234` in base64 is `MTIzNA==`)
```bash
sudo virsh qemu-agent-command nixos '{ "execute": "guest-set-user-password",
      "arguments": { "crypted": false,
                     "username": "root",
                     "password": "MTIzNA==" } }'
```
3. Enjoy error

## Expected behavior
Password has been changed

## Screenshots

## Additional context

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372984
