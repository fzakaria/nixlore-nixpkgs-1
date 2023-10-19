From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gammu: backup of contacts crashes with buffer overflow
Date: Thu, 19 Oct 2023 07:45:52 +0000
Message-ID: <261994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261994
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When backing up contacts from my phone gammu crashes with a message `*** buffer overflow detected ***: terminated` since f900e733c1602b4c46064a9ef0514bb2345a8949

### Steps To Reproduce
I run
~~~
nix run nixpkgs/f900e733c1602b4c46064a9ef0514bb2345a8949#gammu -- -s 0 backup file.vcf
~~~

My config file is
~~~
[gammu]
port=00:25:47:10:0D:2D
connection=bluephonet
name=Nokia 6300 bluetooth
~~~

### Expected behavior

Gammu should back up the contacts from my phone. Like it does on the parent commit  of f900e733c1602b4c46064a9ef0514bb2345a8949 which is 6ddd81bf116f33f66d1a72747bb75bd3e30d3e61.


### Additional context

Not all sub-commands of gammu reach the buffer overflow. These things result in normal behaviour

- `gammu --help` or any command line syntax error --> help text or error message about bad command line args
- `gammu -s 0 getsms 1 2` --> `Function not supported by phone.`
- `gammu -s 0 backupsms myfile` --> works as expected with prompts and creates the backup file
- ... I did not test more

All other file formats that gammu can use for the `backup` command result in the same error:

~~~
gammu -s 0 backup file.lmb
gammu -s 0 backup file.vcs
gammu -s 0 backup file.ldif
gammu -s 0 backup file.ics
gammu -s 0 backup file
~~~

### Notify maintainers

@coroa  maintainer of the gammu derivation

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.57, NixOS, 23.11 (Tapir), 23.11.20231016.ca012a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/xjviahzwa7x51vl51kc3c1k1n1jmhpd5-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261994
