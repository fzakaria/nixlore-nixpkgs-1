From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Prisma
Date: Tue, 11 Feb 2025 12:41:45 +0000
Message-ID: <380427.c2650710627@nixpkgs.nixlore.dev>
In-Reply-To: <380427@nixpkgs.nixlore.dev>
References: <380427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380427#issuecomment-2650710627
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, it's due to https://github.com/NixOS/nixpkgs/pull/370750.

> Correct solution is to fix the 115 dangling symlink issue(s) in the Prisma code.

The issue is not in the Prisma code but the way the package is built here, trying to remove the build and dev dependencies while leaving dangling symlinks to them which are not used at runtime.

[This line](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pr/prisma/package.nix#L67) should probably be removing all `node_modules` directories recursively and not just the root one.

I'll look into fixing this (hopefully today).
