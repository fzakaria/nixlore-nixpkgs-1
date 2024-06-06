From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: 5.15.12 -> 5.15.14, 5.15.16 -> 5.15.17
Date: Thu, 06 Jun 2024 06:44:50 +0000
Message-ID: <317450.c2151525743@nixpkgs.nixlore.dev>
In-Reply-To: <317450@nixpkgs.nixlore.dev>
References: <317450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317450#issuecomment-2151525743
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the first real error is this one?
```
../../../include/QtCore/../../src/corelib/global/qcompilerdetection.h:1069:17: error: expected parameter declarator
    && (defined(__MAC_OS_X_VERSION_MIN_REQUIRED)  && __MAC_OS_X_VERSION_MIN_REQUIRED  < 140000
                ^
/nix/store/4p9q5hhj339yijzxf8jll6li35ngpj2s-libSystem-11.0.0/include/AvailabilityInternal.h:40:49: note: expanded from macro '__MAC_OS_X_VERSION_MIN_REQUIRED'
        #define __MAC_OS_X_VERSION_MIN_REQUIRED __ENVIRONMENT_MAC_OS_X_VERSION_MIN_REQUIRED__
                                                ^
```
which sounds like they messed up their preprocessor spaghetti.

EDIT: for reference, they've forgotten to add backslashes when splitting the preprocessor lines.
https://invent.kde.org/qt/qt/qtbase/-/merge_requests/325
Should be resolved by PR #317686
