From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `pnpmInstallHook`?
Date: Thu, 29 Jan 2026 13:55:48 +0000
Message-ID: <317927.c3817849460@nixpkgs.nixlore.dev>
In-Reply-To: <317927@nixpkgs.nixlore.dev>
References: <317927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317927#issuecomment-3817849460
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it might be better to unify it in the buildNpmPackage which will be moved to javascript.buildNpmPackage.

@Eveeifyeve The problem with this is that it's not a drop in replacement. Pnpm tries to rely on a global store for package fetching instead of doing duplicate fetchs for each npm package. So `buildPnpmPackage` would have a very different implementation from `buildNpmPackage`. In which case, it is entirely necessary to have a separate buildhook, confighook, etc thus a separate builder entirely.
