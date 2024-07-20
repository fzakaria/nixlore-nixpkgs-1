From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gss
Date: Sat, 20 Jul 2024 19:51:54 +0000
Message-ID: <328689.c2241277467@nixpkgs.nixlore.dev>
In-Reply-To: <328689@nixpkgs.nixlore.dev>
References: <328689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328689#issuecomment-2241277467
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wait could this just be expired test data or something
https://git.savannah.gnu.org/cgit/gss.git/tree/tests/krb5context.c
I've tried rebuilding this with clang and this build doesn't exhibit the memory corruption but it does immediately fail the same test
```
make[3]: Entering directory '/build/gss-1.0.4/tests'
make[4]: Entering directory '/build/gss-1.0.4/tests'
PASS: threadsafety.sh
PASS: basic
PASS: saslname
../build-aux/test-driver: line 112:  6711 Segmentation fault      (core dumped) "$@" >> "$log_file" 2>&1
FAIL: krb5context
==============================================================
   GNU Generic Security Service 1.0.4: tests/test-suite.log
==============================================================
 
# TOTAL: 4
# PASS:  3
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
 
.. contents:: :depth: 2
 
FAIL: krb5context
=================
 
loop 0 init failure
gss_accept_sec_context failure
loop 0 accept flag failure (4158594529)
gss_accept_sec_context failure
gss_init_sec_context failure (2)
client gss_wrap failure
server gss_unwrap failure
FAIL krb5context (exit status: 139)
 
```
I have now let down my hair, put on my freest pair of sneakers and started galloping in The Savannah https://git.savannah.gnu.org/cgit/gss.git/tree/tests/krb5context.c and it sure looks like any memory corruption was due to it immediately imploding when it tries to create a context and then doing some inappropriate cleanup
