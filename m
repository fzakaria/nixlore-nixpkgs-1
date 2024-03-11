From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Mon, 11 Mar 2024 17:08:39 +0000
Message-ID: <290808.c1988982112@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1988982112
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using that flag I was able to advance further into the buildPhase.
However, I've a met a new blocking issue.
It appears nix build is tapping into my local environment to fetch Apple related framework files.
```
In file included from /private/tmp/nix-build-corretto-11.0.20.9.1.drv-2/source/installers/mac/tar/corretto-build/buildRoot/src/java.base/macosx/native/libjava/HostLocaleProvi
derAdapter_md.c:28:                                                                                                                                                           
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/System/Library/Frameworks/CoreFoundation.framework/He
aders/CoreFoundation.h:76:                                                                                                                                                    
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/System/Library/Frameworks/CoreFoundation.framework/He
aders/CFPropertyList.h:18:                                                                                                                                                    
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/System/Library/Frameworks/CoreFoundation.framework/He
aders/CFStream.h:16:                                                                                                                                                          
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/System/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1218:83:
 error: expected ','                                                                                                                                                          
    kCFURLBookmarkCreationWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0))  API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 11 ), // Mac OS X 10.7.3 and later, 
include information in the bookmark data which allows the same sandboxed process to access the resource after being relaunched
```
I thought nix builds were pure?

Full log: https://gist.github.com/pcasaretto/e2aed869acd7ac07f0dff44f808368bc
