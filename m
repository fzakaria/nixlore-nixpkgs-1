From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-backup: init at 1.1.4
Date: Wed, 26 Mar 2025 01:45:08 +0000
Message-ID: <392426.c2753034382@nixpkgs.nixlore.dev>
In-Reply-To: <392426@nixpkgs.nixlore.dev>
References: <392426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392426#issuecomment-2753034382
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
bash-5.2# /nix/store/z04pv5kb84a3ppb86gx6nq5ighjl76fh-qr-backup-1.1.4/bin/qr-backup --skip-checks <<<'test' --backup-date 2022-09-22 --encrypt PASSWORD
CRITICAL: [gpg stdout] b''
CRITICAL: [gpg stderr] b"gpg: Fatal: can't create directory '/homeless-shelter/.gnupg': No such file or directory\n"
CRITICAL: [gpg exit] 2
bash-5.2#
```
*sigh*. That’ll do it.

`gpg` fails during testing because `$HOME` is set to a nonexistent directory during package builds.

***

*Annnnnd*, through the magic of `export GNUPGHOME="$(mktemp -d)"`
```
0 failures
```
