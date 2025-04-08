From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] strongswan: 5.9.14 -> 6.0.2
Date: Tue, 08 Apr 2025 23:02:50 +0000
Message-ID: <362302.c2787833177@nixpkgs.nixlore.dev>
In-Reply-To: <362302@nixpkgs.nixlore.dev>
References: <362302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362302#issuecomment-2787833177
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the build failure?

```
error: builder for '/nix/store/kgfgb3cfm58b031hq8wfbk2cgfs161jl-strongswan-6.0.1.drv' failed with exit code 2;
       last 25 log lines:
       >       |                    ^
       > keychain_creds.c:156:3: warning: 'SecKeychainRemoveCallback' is deprecated: first deprecated in macOS 10.10 - SecKeychain is deprecated [-Wdeprecated-declarations]
       >   156 |                 SecKeychainRemoveCallback((SecKeychainCallback)keychain_cb);
       >       |                 ^
       > /nix/store/8ldrqhwd6fwl8vh30azw15v7k5jy35d5-apple-sdk-13.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecKeychain.h:541:10: note: 'SecKeychainRemoveCallback' has been explicitly marked deprecated here
       >   541 | OSStatus SecKeychainRemoveCallback(SecKeychainCallback callbackFunction)
       >       |          ^
       > keychain_creds.c:156:30: warning: 'SecKeychainCallback' is deprecated: first deprecated in macOS 10.10 - SecKeychain is deprecated [-Wdeprecated-declarations]
       >   156 |                 SecKeychainRemoveCallback((SecKeychainCallback)keychain_cb);
       >       |                                            ^
       > /nix/store/8ldrqhwd6fwl8vh30azw15v7k5jy35d5-apple-sdk-13.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecKeychain.h:519:20: note: 'SecKeychainCallback' has been explicitly marked deprecated here
       >   519 | typedef OSStatus (*SecKeychainCallback)(SecKeychainEvent keychainEvent, SecKeychainCallbackInfo *info, void * __nullable context)
       >       |                    ^
       > 9 warnings and 5 errors generated.
```
