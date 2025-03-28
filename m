From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: fix build for FreeBSD
Date: Fri, 28 Mar 2025 17:19:05 +0000
Message-ID: <387520.c2761974824@nixpkgs.nixlore.dev>
In-Reply-To: <387520@nixpkgs.nixlore.dev>
References: <387520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387520#issuecomment-2761974824
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken the build for Linux…

```
FAILED: obj/lib/util/nssutil.secload.o 
gcc -MMD -MF obj/lib/util/nssutil.secload.o.d -DNSS_FIPS_DISABLED -DNSS_NO_INIT_SUPPORT -DNSS_X86_OR_X64 -DNSS_X64 -DNSS_USE_64 -DUSE_UTIL_DIRECTLY -DNO_NSPR_10_SUPPORT -DSSL_DISABLE_DEPRECATED_CIPHER_SUITE_NAMES -DHAVE_STRERROR -DXP_UNIX -D_REENTRANT -DNDEBUG -I/nix/store/ba5a0lln1j729a5i8dqzf3zhd229n9w4-nspr-4.36-dev/include -I/nix/store/rvjn0zzi97rix7qsvrw35v87brrlfk97-nss-3.101.2/private/nss -I/nix/store/rvjn0zzi97rix7qsvrw35v87brrlfk97-nss-3.101.2/public/nss -fPIC -pipe -ffunction-sections -fdata-sections -m64 -Werror -Wall -Wshadow -O2 -std=c99  -c ../../lib/util/secload.c -o obj/lib/util/nssutil.secload.o
../../lib/util/secload.c: In function 'loader_GetOriginalPathname':
../../lib/util/secload.c:44:23: error: implicit declaration of function 'readlink' [-Wimplicit-function-declaration]
   44 |            ((retlen = readlink(input, resolved, len - 1)) > 0)) {
      |                       ^~~~~~~~
[327/1053] gcc -MMD -MF obj/lib/util/nssutil.secport.o.d -DNSS_FIPS_DISABLED -DNSS_NO_INIT_SUPPORT -DNSS_X86_OR_X64 -DNSS_X64 -DNSS_USE_64 -DUSE_UTIL_DIRECTLY -DNO_NSPR_10_SUPPORT -DSSL_DISABLE_DEPRECATED_CIPHER_SUITE_NAMES -DHAVE_STRERROR -DXP_UNIX -D_REENTRANT -DNDEBUG -I/nix/store/ba5a0lln1j729a5i8dqzf3zhd229n9w4-nspr-4.36-dev/include -I/nix/store/rvjn0zzi97rix7qsvrw35v87brrlfk97-nss-3.101.2/private/nss -I/nix/store/rvjn0zzi97rix7qsvrw35v87brrlfk97-nss-3.101.2/public/nss -fPIC -pipe -ffunction-sections -fdata-sections -m64 -Werror -Wall -Wshadow -O2 -std=c99  -c ../../lib/util/secport.c -o obj/lib/util/nssutil.secport.o
FAILED: obj/lib/util/nssutil.secport.o 
gcc -MMD -MF obj/lib/util/nssutil.secport.o.d -DNSS_FIPS_DISABLED -DNSS_NO_INIT_SUPPORT -DNSS_X86_OR_X64 -DNSS_X64 -DNSS_USE_64 -DUSE_UTIL_DIRECTLY -DNO_NSPR_10_SUPPORT -DSSL_DISABLE_DEPRECATED_CIPHER_SUITE_NAMES -DHAVE_STRERROR -DXP_UNIX -D_REENTRANT -DNDEBUG -I/nix/store/ba5a0lln1j729a5i8dqzf3zhd229n9w4-nspr-4.36-dev/include -I/nix/store/rvjn0zzi97rix7qsvrw35v87brrlfk97-nss-3.101.2/private/nss -I/nix/store/rvjn0zzi97rix7qsvrw35v87brrlfk97-nss-3.101.2/public/nss -fPIC -pipe -ffunction-sections -fdata-sections -m64 -Werror -Wall -Wshadow -O2 -std=c99  -c ../../lib/util/secport.c -o obj/lib/util/nssutil.secport.o
../../lib/util/secport.c: In function 'NSS_PutEnv_Util':
../../lib/util/secport.c:743:20: error: implicit declaration of function 'setenv'; did you mean 'getenv'? [-Wimplicit-function-declaration]
  743 |     setEnvFailed = setenv(envVarName, envValue, 1);
      |                    ^~~~~~
      |                    getenv
```
