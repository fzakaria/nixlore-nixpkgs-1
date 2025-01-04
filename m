From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: use default configure script on windows
Date: Sat, 04 Jan 2025 02:33:05 +0000
Message-ID: <366922.c2570014184@nixpkgs.nixlore.dev>
In-Reply-To: <366922@nixpkgs.nixlore.dev>
References: <366922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366922#issuecomment-2570014184
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't seem like I can avoid a rebuild on other platforms, as patches will now be an empty list, `dontConfigure` is unset, etc.

Your changes only affect mingw targets, and the pkgsCross are not build as part of the testing. That means changes like this kinda rely on code reviewers instead of hydra to test the changes on the target environment. (This means that they don't block merges, but also that they are brittle and easily broken). I'm running a build locally of the cross target package. I'll update in a bit when that's done.
