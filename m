From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] strongswan: 5.9.14 -> 6.0.2
Date: Sat, 07 Jun 2025 13:14:03 +0000
Message-ID: <362302.c2952481737@nixpkgs.nixlore.dev>
In-Reply-To: <362302@nixpkgs.nixlore.dev>
References: <362302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362302#issuecomment-2952481737
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 362302`
Commit: `f88afecb9753dda6b71249748e8de1064258567f`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- networkmanager-l2tp
- networkmanager_strongswan
- strongswan
- strongswanNM
- strongswanTNC
- strongswanTPM

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- networkmanager-l2tp
- networkmanager_strongswan
- strongswan
- strongswanNM
- strongswanTNC
- strongswanTPM

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- strongswan
- strongswanTPM

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- strongswan
- strongswanTPM

---

Error logs: `x86_64-darwin`

strongswan
<pre>  541 | OSStatus SecKeychainRemoveCallback(SecKeychainCallback callbackFunction)
      |          ^
keychain_creds.c:156:30: warning: 'SecKeychainCallback' is deprecated: first deprecated in macOS 10.10 - SecKeychain is deprecated [-Wdeprecated-declarations]
  156 |                 SecKeychainRemoveCallback((SecKeychainCallback)keychain_cb);
      |                                            ^
/nix/store/kri526xjsfawkha64lgkiaj0ifa4dp3v-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecKeychain.h:519:20: note: 'SecKeychainCallback' has been explicitly marked deprecated here
  519 | typedef OSStatus (*SecKeychainCallback)(SecKeychainEvent keychainEvent, SecKeychainCallbackInfo *info, void * __nullable context)
      |                    ^
9 warnings and 5 errors generated.
make[5]: *** [Makefile:598: keychain_creds.lo] Error 1
make[5]: Leaving directory '/private/tmp/nix-build-strongswan-6.0.1.drv-0/source/src/libstrongswan/plugins/keychain'
make[4]: *** [Makefile:2366: all-recursive] Error 1
make[4]: Leaving directory '/private/tmp/nix-build-strongswan-6.0.1.drv-0/source/src/libstrongswan'
make[3]: *** [Makefile:1431: all] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-strongswan-6.0.1.drv-0/source/src/libstrongswan'
make[2]: *** [Makefile:541: all-recursive] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-strongswan-6.0.1.drv-0/source/src'
make[1]: *** [Makefile:602: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-strongswan-6.0.1.drv-0/source'
make: *** [Makefile:513: all] Error 2</pre>

strongswanTPM
<pre>  541 | OSStatus SecKeychainRemoveCallback(SecKeychainCallback callbackFunction)
      |          ^
keychain_creds.c:156:30: warning: 'SecKeychainCallback' is deprecated: first deprecated in macOS 10.10 - SecKeychain is deprecated [-Wdeprecated-declarations]
  156 |                 SecKeychainRemoveCallback((SecKeychainCallback)keychain_cb);
      |                                            ^
/nix/store/kri526xjsfawkha64lgkiaj0ifa4dp3v-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecKeychain.h:519:20: note: 'SecKeychainCallback' has been explicitly marked deprecated here
  519 | typedef OSStatus (*SecKeychainCallback)(SecKeychainEvent keychainEvent, SecKeychainCallbackInfo *info, void * __nullable context)
      |                    ^
9 warnings and 5 errors generated.
make[5]: *** [Makefile:598: keychain_creds.lo] Error 1
make[5]: Leaving directory '/private/tmp/nix-build-strongswan-6.0.1.drv-2/source/src/libstrongswan/plugins/keychain'
make[4]: *** [Makefile:2366: all-recursive] Error 1
make[4]: Leaving directory '/private/tmp/nix-build-strongswan-6.0.1.drv-2/source/src/libstrongswan'
make[3]: *** [Makefile:1431: all] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-strongswan-6.0.1.drv-2/source/src/libstrongswan'
make[2]: *** [Makefile:541: all-recursive] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-strongswan-6.0.1.drv-2/source/src'
make[1]: *** [Makefile:602: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-strongswan-6.0.1.drv-2/source'
make: *** [Makefile:513: all] Error 2</pre>

---

Error logs: `aarch64-darwin`

strongswan
<pre>  541 | OSStatus SecKeychainRemoveCallback(SecKeychainCallback callbackFunction)
      |          ^
keychain_creds.c:156:30: warning: 'SecKeychainCallback' is deprecated: first deprecated in macOS 10.10 - SecKeychain is deprecated [-Wdeprecated-declarations]
  156 |                 SecKeychainRemoveCallback((SecKeychainCallback)keychain_cb);
      |                                            ^
/nix/store/hrhp220iqxbnqjrl8i5s433hwpr27n5f-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecKeychain.h:519:20: note: 'SecKeychainCallback' has been explicitly marked deprecated here
  519 | typedef OSStatus (*SecKeychainCallback)(SecKeychainEvent keychainEvent, SecKeychainCallbackInfo *info, void * __nullable context)
      |                    ^
9 warnings and 5 errors generated.
make[5]: *** [Makefile:598: keychain_creds.lo] Error 1
make[5]: Leaving directory '/private/tmp/nix-build-strongswan-6.0.1.drv-3/source/src/libstrongswan/plugins/keychain'
make[4]: *** [Makefile:2366: all-recursive] Error 1
make[4]: Leaving directory '/private/tmp/nix-build-strongswan-6.0.1.drv-3/source/src/libstrongswan'
make[3]: *** [Makefile:1431: all] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-strongswan-6.0.1.drv-3/source/src/libstrongswan'
make[2]: *** [Makefile:541: all-recursive] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-strongswan-6.0.1.drv-3/source/src'
make[1]: *** [Makefile:602: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-strongswan-6.0.1.drv-3/source'
make: *** [Makefile:513: all] Error 2</pre>

strongswanTPM
<pre>  541 | OSStatus SecKeychainRemoveCallback(SecKeychainCallback callbackFunction)
      |          ^
keychain_creds.c:156:30: warning: 'SecKeychainCallback' is deprecated: first deprecated in macOS 10.10 - SecKeychain is deprecated [-Wdeprecated-declarations]
  156 |                 SecKeychainRemoveCallback((SecKeychainCallback)keychain_cb);
      |                                            ^
/nix/store/hrhp220iqxbnqjrl8i5s433hwpr27n5f-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecKeychain.h:519:20: note: 'SecKeychainCallback' has been explicitly marked deprecated here
  519 | typedef OSStatus (*SecKeychainCallback)(SecKeychainEvent keychainEvent, SecKeychainCallbackInfo *info, void * __nullable context)
      |                    ^
9 warnings and 5 errors generated.
make[5]: *** [Makefile:598: keychain_creds.lo] Error 1
make[5]: Leaving directory '/private/tmp/nix-build-strongswan-6.0.1.drv-1/source/src/libstrongswan/plugins/keychain'
make[4]: *** [Makefile:2366: all-recursive] Error 1
make[4]: Leaving directory '/private/tmp/nix-build-strongswan-6.0.1.drv-1/source/src/libstrongswan'
make[3]: *** [Makefile:1431: all] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-strongswan-6.0.1.drv-1/source/src/libstrongswan'
make[2]: *** [Makefile:541: all-recursive] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-strongswan-6.0.1.drv-1/source/src'
make[1]: *** [Makefile:602: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-strongswan-6.0.1.drv-1/source'
make: *** [Makefile:513: all] Error 2</pre>
