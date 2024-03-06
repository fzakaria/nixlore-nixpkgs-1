From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halloy: run under wayland, if available
Date: Wed, 06 Mar 2024 19:01:47 +0000
Message-ID: <289013.c1981582046@nixpkgs.nixlore.dev>
In-Reply-To: <289013@nixpkgs.nixlore.dev>
References: <289013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289013#issuecomment-1981582046
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 289013` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- halloy

Compilation failed due to:
```
  warning: mac-notification-sys@0.5.6: In file included from objc/notify.m:1:
  warning: mac-notification-sys@0.5.6: objc/notify.h:1:9: fatal error: 'Cocoa/Cocoa.h' file not found
  warning: mac-notification-sys@0.5.6: #import <Cocoa/Cocoa.h>
  warning: mac-notification-sys@0.5.6:         ^~~~~~~~~~~~~~~
  warning: mac-notification-sys@0.5.6: 1 error generated.
```
It seems `darwin.apple_sdk.frameworks.Cocoa` is missing from `buildInputs` for darwin…
