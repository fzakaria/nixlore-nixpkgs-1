From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plymouth-tpm2-totp: init
Date: Wed, 13 Aug 2025 16:30:00 +0000
Message-ID: <424861.c3184612803@nixpkgs.nixlore.dev>
In-Reply-To: <424861@nixpkgs.nixlore.dev>
References: <424861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424861#issuecomment-3184612803
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The [`tpm2-totp` README](https://github.com/tpm2-software/tpm2-totp/blob/master/README.md) is pretty good.

I open https://github.com/tpm2-software/tpm2-totp/blob/master/README.md#setup-1 and try the first suggested command:

```
% tpm2-totp init
Unknown command: generate, calculate, reseal, recover, clean.

Usage: [options] {generate|calculate|reseal|recover|clean}
Options:
    -h, --help      print help
    -b, --banks     Selected PCR banks (default: SHA1,SHA256)
    -l, --label     Label to use for display in the TOTP authenticator app (default: TPM2-TOTP)
    -N, --nvindex   TPM NV index to store data (default: 0x018094AF)
    -P, --password  Password for recovery/resealing (default: None)
    -p, --pcrs      Selected PCR registers (default: 0,2,4,6)
    -t, --time      Show the time used for calculation
    -T, --tcti      TCTI to use
    -v, --verbose   print verbose messages
```

This is just awful

> Maybe the option description should mention that tpm2-totp setup has to be done separately?

The number one complaint about NixOS is the (lack of) documentation. A `meta.doc` attribute with a simple working quick start guide would be perfect for this module
