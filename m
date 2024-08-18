From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Sun, 18 Aug 2024 06:16:14 +0000
Message-ID: <328544.c2295131402@nixpkgs.nixlore.dev>
In-Reply-To: <328544@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#issuecomment-2295131402
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I still need to figure out is if we maybe need to use `yarn pack` instead of `npm pack` (to be able to pass yarn flags reliably to all yarn* hooks), the installation of executables and manuals will probably stay the same.

That sounds more correct, and it will also justify separating the hooks.

> Maybe we can create a "shared" set of these functions (`installNodeMan`, `wrapNodePrograms` or something to that effect?), use them in `yarnInstallHook`, create a `yarnFixupHook` too.

After speculating the idea suggested by me and implemented in https://github.com/NixOS/nixpkgs/pull/335504 , I was thinking of another option: Using Nix to share the code! Here's a draft:

- https://github.com/NixOS/nixpkgs/pull/335523
