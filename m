From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Tue, 01 Jul 2025 14:55:56 +0000
Message-ID: <410912.r2975071307@nixpkgs.nixlore.dev>
In-Reply-To: <410912@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#pullrequestreview-2975071307
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Finally porting my config and trying this out. Sorry for the wait!

I’ve got it to be mostly free of everything outside of settings now and it seems to work fine after figuring out the imapsieve insanity. YMMV.

https://git.dblsaiko.net/systems/commit/?h=push-pmtkvsqnqlzn

I made some changes in the module to get it to work, I think I put all of it in the review comments here though. https://github.com/2xsaiko/nixpkgs/commit/push-nnmrwwtsowql

---

Also, this definitely needs to be looked into: you can’t put bare paths in cfg.settings or it will try to import (and interpret them as a NixOS module, from what I can see in the stack trace) for some reason. What the fuck.

```
settings = {
  blargh = ./dovecot/report-spam.sieve;
}
```

```
       error: syntax error, expecting ']'
       at /nix/store/0jhxh3sg3j00jw0krdvd2602vwalqygk-wsnj7c1kijf94j2i37hdnpmxkxgqwjzv-source/configurations/polaris/dovecot/report-spam.sieve:1:28:
            1| require ["vnd.dovecot.pipe", "copy", "imapsieve", "environment", "variables"];
             |                            ^
            2|
```

Putting the path into "${…}" works.
