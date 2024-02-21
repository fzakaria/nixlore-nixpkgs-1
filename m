From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Wed, 21 Feb 2024 23:27:20 +0000
Message-ID: <288841.c1958322371@nixpkgs.nixlore.dev>
In-Reply-To: <288841@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#issuecomment-1958322371
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would you say, should we use string literals for specifying the compiler? Or should we try to do something only using the derivation supplied in the `compiler` attribute? (something like `--compiler=${lib.getExe compiler}`) (some D compilers don't have their `meta.mainProgram` set, but that's an easy fix)

Using `getExe` sounds good, just tested and dub accepts a full path to the compiler. Currently our ldc package doesn't have `meta.mainProgram` but I've added it to dmd in #287854

> About the `pname`s (if we're talking about the ones in `generic.nix`): that can't really be done better, as that's a generic builder, where we don't know the `pname` ahead of time.

Cool no worries
