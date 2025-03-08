From: "doggobit0" <doggobit0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: efivar
Date: Sat, 08 Mar 2025 22:19:09 +0000
Message-ID: <388309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388309
X-GitHub-Login: doggobit0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

I was trying to build the Raspberry Pi SD image targeting `armv7l-linux` while on `x86_64-linux`. I'd appreciate any suggestions/insight into how I could approach this. Thanks :)

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/ml1h67v7qmhrk8bq49i8x8y5s7kc5y1g-efivar-armv7l-unknown-linux-gnueabihf-39.drv' failed with exit code 2;
       last 25 log lines:
       >       |                                                                                  long unsigned int
       >       |                                                                                %llx
       >   364 |                                       iter->esl->signature_list_size,
       >   365 |                                       (intmax_t)(iter->len - iter->offset), iter->offset);
       >       |                                                                             ~~~~~~~~~~~~
       >       |                                                                                 |
       >       |                                                                                 off_t {aka long long int}
       > esl-iter.c:396:29: error: cast to pointer from integer of different size []
       >   396 |                 iter->esl = (efi_signature_list_t *)((intptr_t)iter->buf
       >       |                             ^
       > esl-iter.c:414:74: error: format '%lx' expects argument of type 'long unsigned int', but argument 4 has type 'off_t' {aka 'long long int'} []
       >   414 |                         warnx("correcting ESL size from %d to %jd at 0x%lx",
       >       |                                                                        ~~^
       >       |                                                                          |
       >       |                                                                          long unsigned int
       >       |                                                                        %llx
       >   415 |                               iter->esl->signature_list_size,
       >   416 |                               (intmax_t)(iter->len - iter->offset), iter->offset);
       >       |                                                                     ~~~~~~~~~~~~
       >       |                                                                         |
       >       |                                                                         off_t {aka long long int}
       > cc1: all warnings being treated as errors
       > make[1]: *** [/build/source/src/include/rules.mk:53: esl-iter.o] Error 1
       > make[1]: Leaving directory '/build/source/src'
       > make: *** [Makefile:17: all] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.79, NixOS, 24.11 (Vicuna), 24.11.20250226.f44bd8c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/fy7zcm8ya6p215wvrlqrl8022da6asn0-source`


### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/388309
