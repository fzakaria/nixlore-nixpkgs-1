From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana: fix build failure on darwin
Date: Fri, 22 Mar 2024 07:22:30 +0000
Message-ID: <297968.c2014496985@nixpkgs.nixlore.dev>
In-Reply-To: <297968@nixpkgs.nixlore.dev>
References: <297968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297968#issuecomment-2014496985
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news! the package successfully builds on `aarch64-darwin`.

Unfortunately, it fails on `x86_64-darwin` with `no member named 'aligned_alloc' in the global namespace.`. I fixed this by borrowing the fix from [here](https://github.com/NixOS/nixpkgs/blob/d70d9425f49f9aba3c49e2c389fe6d42bac8c5b0/pkgs/development/tools/analysis/snyk/default.nix#L20-L22).

Later it fails to build https://github.com/mattn/go-ieproxy, which seems to be related to https://github.com/NixOS/nixpkgs/pull/243298#issuecomment-1636796929

Error while trying to build `go-ieproxy`:
```
# github.com/mattn/go-ieproxy
In file included from ../go/pkg/mod/github.com/mattn/go-ieproxy@v0.0.3/ieproxy_darwin.go:7:
In file included from /nix/store/fgvsc1in07pjmp057dar58k2wms3nk6b-apple-framework-CFNetwork-11.0.0/Library/Frameworks/CFNetwork.framework/Headers/CFProxySup>
In file included from /nix/store/fgvsc1in07pjmp057dar58k2wms3nk6b-apple-framework-CFNetwork-11.0.0/Library/Frameworks/CFNetwork.framework/Headers/CFNetworkD>
In file included from /nix/store/ybqjzlwc8iazf693ffkvifj23zlsqf8p-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/>
In file included from /nix/store/ybqjzlwc8iazf693ffkvifj23zlsqf8p-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/>
In file included from /nix/store/ybqjzlwc8iazf693ffkvifj23zlsqf8p-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/>
/nix/store/ybqjzlwc8iazf693ffkvifj23zlsqf8p-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1189:83: error>
    kCFURLBookmarkCreationWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0))  API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 11 ), // Mac OS X >
                                                                                  ^
/nix/store/ybqjzlwc8iazf693ffkvifj23zlsqf8p-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1190:98: error>
    kCFURLBookmarkCreationSecurityScopeAllowOnlyReadAccess API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 12 )>
                                                                                                 ^
/nix/store/ybqjzlwc8iazf693ffkvifj23zlsqf8p-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1200:85: error>
    kCFURLBookmarkResolutionWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 10 ), // Mac OS X>
                                                                                    ^
3 errors generated.
```
