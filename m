From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-ga: fix missing 'passwd' executable
Date: Sat, 11 Jan 2025 16:59:30 +0000
Message-ID: <370546.c2585340915@nixpkgs.nixlore.dev>
In-Reply-To: <370546@nixpkgs.nixlore.dev>
References: <370546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370546#issuecomment-2585340915
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix does not work anymore, I don't know why.
That works with 23.11, but does not work with 24.11

I'm changing password using virsh.
Without wrapping:
```bash
❯ sudo virsh qemu-agent-command nixos '{ "execute": "guest-set-user-password",
      "arguments": { "crypted": false,
                     "username": "root",
                     "password": "MTIzNA==" } }'
[sudo] password for sunder: 
error: internal error: unable to execute QEMU agent command 'guest-set-user-password': child process has failed to set user password: failed to exec 'chpasswd': No such file or directory
```
With wrapping
```bash
sudo virsh qemu-agent-command nixos '{ "execute": "guest-set-user-password",
      "arguments": { "crypted": false,
                     "username": "root",
                     "password": "MTIzNA==" } }'
{"return":{}}
```
And it's half-working. The password has been changed, but instead of `1234` there is bullshit and I can't login to root anymore :).
