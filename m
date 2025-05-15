From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: Enable new extra test
Date: Thu, 15 May 2025 06:34:56 +0000
Message-ID: <407077.rc2090386160@nixpkgs.nixlore.dev>
In-Reply-To: <407077.rc2090368683@nixpkgs.nixlore.dev>
References: <407077@nixpkgs.nixlore.dev> <407077.rc2090368683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407077#discussion_r2090386160
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -133,7 +134,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doCheck = false;

Oh, right, this needs the strangely named `openssh.tests.openssh` to check correctly. On the Darwin community builder, we get:

```
run test agent-pkcs11.sh ...

WARNING: Unsafe (group or world writable) directory permissions found:
 /private/tmp

These could be abused to locally escalate privileges.  If you are
sure that this is not a risk (eg there are no other users), you can
bypass this check by setting TEST_SSH_UNSAFE_PERMISSIONS=1

using token library /nix/store/p1kind2f4r3js8i1j4dd21hbjb73s1af-softhsm-2.6.1/lib/softhsm/libsofthsm2.so
sandbox initialization failed: Operation not permitted
ssh connect failed (exit code 255)
sandbox initialization failed: Operation not permitted
ssh connect failed (exit code 255)
failed pkcs11 agent test
make[1]: *** [Makefile:285: t-extra] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-openssh-test-10.0p2.drv-1/openssh-10.0p1/regress'
make: *** [Makefile:787: extra-tests] Error 2
```
