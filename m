From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `vmTools.runInLinuxVM` fails upon `__structuredAttrs = true`, complaining `mkdir: missing operand`
Date: Thu, 15 Aug 2024 05:41:58 +0000
Message-ID: <334705.c2290688166@nixpkgs.nixlore.dev>
In-Reply-To: <334705@nixpkgs.nixlore.dev>
References: <334705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334705#issuecomment-2290688166
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally found a way to print the Bash xtrace:

```
❯ nix-build --no-out-link --expr "with (import ./. { }); lib.overrideDerivation (vmTools.runInLinuxVM (hello.overrideAttrs (previousAttrs: {  __structuredAttrs = true; }))) (drv: { args = [ ''-x'' ] ++ drv.args; })"
this derivation will be built:
  /nix/store/m56vwisrf5npi8v15y8r7q1rv1k82lax-hello-2.12.1.drv
building '/nix/store/m56vwisrf5npi8v15y8r7q1rv1k82lax-hello-2.12.1.drv'...
+ export
+ PATH=/nix/store/cnknp3yxfibxjhila0sjd1v3yglqssng-coreutils-9.5/bin
+ mkdir xchg
+ mv saved-env xchg/
+ eval ''
+ '[' '' = 1 ']'
+ cat
+ mkdir -p -m 0700
mkdir: missing operand
Try 'mkdir --help' for more information.
error: builder for '/nix/store/m56vwisrf5npi8v15y8r7q1rv1k82lax-hello-2.12.1.drv' failed with exit code 1;
       last 10 log lines:
       > + export
       > + PATH=/nix/store/cnknp3yxfibxjhila0sjd1v3yglqssng-coreutils-9.5/bin
       > + mkdir xchg
       > + mv saved-env xchg/
       > + eval ''
       > + '[' '' = 1 ']'
       > + cat
       > + mkdir -p -m 0700
       > mkdir: missing operand
       > Try 'mkdir --help' for more information.
       For full logs, run 'nix log /nix/store/m56vwisrf5npi8v15y8r7q1rv1k82lax-hello-2.12.1.drv'.
```

The `mkdir` line without the operand slipped off my radar because I thought "$out" would never be empty.

https://github.com/NixOS/nixpkgs/blob/aa5646ff3b45bb04fbc9b56c7e88263623308455/pkgs/build-support/vm/default.nix#L277

Cc: @edolstra, who authored this line.
