From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Tue, 12 Mar 2024 06:17:44 +0000
Message-ID: <290808.c1990795947@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1990795947
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The particular error you have seems to [stem from mixing SDKs](https://discourse.nixos.org/t/need-help-from-darwin-users-syntax-errors-in-library-frameworks-foundation-framework-headers/30467/2).

(FYI: Your two links link to `basic.m4` and `toolchain.m4` but it reads like you intended to link to the same file.)

From the code you linked, some ideas: Maybe run with `--wity-sysroot` (don't know what this would be, though). Do we maybe need `xcode` additionally to `xcbuild`?

Can you also share your current state (i.e push)?
