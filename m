From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_prisma-engines_5.12.1_=E2=86=92_5.14.0?=
Date: Sat, 25 May 2024 15:01:02 +0000
Message-ID: <314615.c2131302972@nixpkgs.nixlore.dev>
In-Reply-To: <314615@nixpkgs.nixlore.dev>
References: <314615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314615#issuecomment-2131302972
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can open a PR to update it but be aware that it will likely be rejected as it is or will take a while to merge. Updating the engines and Prisma CLI must happen in lockstep, and while the former is easy and uncontroversial, the latter is problematic and has been stalling the regular updates for quite some time already.

There's a consensus that `nodePackages` are being phased out and new and updated packages need to be moved out of there and be built with `buildNpmPackage`, which doesn't quite work for Prisma because of pnpm. I'm yet to try throwing out the pnpm lockfile and installing the dependencies with npm, as it was suggested the last time (and as other pnpm based projects are currently being built in nixpkgs), and I'm even not as opposed to this idea anymore as previously: the CLI actually has a pretty high chance of working with the wrong versions of dependencies (I wouldn't trust the client though). That said, I suspect further problems down the road given the complex build process of Prisma's TS codebase. Any help would be appreciated.
