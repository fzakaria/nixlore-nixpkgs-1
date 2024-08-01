From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Recent changes break emacs-macport build
Date: Thu, 01 Aug 2024 18:54:55 +0000
Message-ID: <331583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331583
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the last few days (specifically, this range: https://github.com/NixOS/nixpkgs/compare/038fb464fcfa79b4f08131b07f2d8c9a6bcc4160...c3392ad349a5227f4a3464dce87bcc5046692fce, between commits `038fb464fcfa79b4f08131b07f2d8c9a6bcc4160` and `c3392ad349a5227f4a3464dce87bcc5046692fce`), something changed in either the Emacs or Darwin build environments that has caused the `emacs29-macport` build to fail.

The first error in the build is this, followed by many others:
```
In file included from macappkit.m:41:
./macappkit.h:355:1: error: duplicate interface definition for class 'NSTouchBarItem'
@interface NSTouchBarItem : NSObject <NSCoding>
^
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331583
