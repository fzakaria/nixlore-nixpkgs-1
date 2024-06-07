From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `pnpmInstallHook`?
Date: Fri, 07 Jun 2024 07:17:40 +0000
Message-ID: <317927.c2154240497@nixpkgs.nixlore.dev>
In-Reply-To: <317927@nixpkgs.nixlore.dev>
References: <317927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317927#issuecomment-2154240497
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not as aware about the technical side of this as you guys, but here's what I think:

In nixpkgs, we have all sorts of helper functions specific to languages. We also have one specific to tooling, `buildNpmPackage`. Unless the idea of bundler-specific helper functions itself is contested, I think we should do the same with any bundler that's to be supported, `pnpm`, `yarn`, `bun`, `deno`, etc. (for the record, I'm not saying we should support all but rather the idea of consistency).

Since `buildNpmPackage` exists, any package maintainer would reasonably expect there to be one for `pnpm` et al. For that reason alone, I think it's better to have a `buildPnpmPackage` than more hooks. (it also makes the derivation verbose for no benefit that I can see at least)
