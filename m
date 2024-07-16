From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name: `testVersion` -> `versionCheckHook` where applicable
Date: Tue, 16 Jul 2024 06:31:37 +0000
Message-ID: <327517.c2230124310@nixpkgs.nixlore.dev>
In-Reply-To: <327517@nixpkgs.nixlore.dev>
References: <327517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327517#issuecomment-2230124310
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I object to a treewide mass rebuild PR that uses it if it's not a net benefit.

I partially agree with this argument, but not exactly with how it is phrased: We have a `staging` branch specifically to not really trigger mass rebuilds, because the `staging` receives all the time changes that trigger such mass rebuilds, and sometimes even basic stuff like compilers and `zlib` don't build on it, and eventually in a `staging-next` cycle things stabilize.

I do agree that in terms of potential `master` -> `staging` merge conflicts issues, and also because this PR is so big, it'd be better to only touch here leaf packages that don't trigger mass rebuilds. Also we should remember the main motivation for creating the hook was especially significant for leaf packages:

https://github.com/NixOS/nixpkgs/blob/716331fb51dea939278290ea2b22f5a47cb46104/doc/stdenv/passthru.chapter.md?plain=1#L86-L88

Additionally, running a nixpkgs-review on this PR would be easier if only leaf packages would be touched. Perhaps we should limit this to less then 200 rebuilds? The hard part would be to filter out from the current PR the mass rebuild triggering packages...

See also discussion that started here (which was the seed for the idea of this hook):

https://discourse.nixos.org/t/improve-the-jdk-infrastructure-on-nixpkgs/45678/7
