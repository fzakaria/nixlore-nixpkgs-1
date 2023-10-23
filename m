From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: synthetic buildPlatform
Date: Mon, 23 Oct 2023 01:28:19 +0000
Message-ID: <262721.c1774285129@nixpkgs.nixlore.dev>
In-Reply-To: <262721@nixpkgs.nixlore.dev>
References: <262721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262721#issuecomment-1774285129
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It was too much work and is even more work now 😓

> Not to mention all the out-of-tree mkDerivation calls

Well okay then; instead:

1. Treewide: script adds `strictDeps=false` to every file that doesn't have it.
2. `mkDerivation` is changed to `lib.warn` if `strictDeps` attribute is missing, alerting people that in the next release it will default to `true`.
   - This prevents people from adding code to nixpkgs which implicitly relies on `strictDeps=false`, since our CI blocks
   - Out-of-tree users will be notified of the impending change.
3. Wait one release cycle
4. Change the default from `false` to `true`

plus of course your suggestion to

> The current default could be added explicitly to mkShell `strictDeps = if config.strictDepsByDefault then true else stdenv.hostPlatform != stdenv.buildPlatform`

Can you see any severe problem with this plan?  If not, I'm motivated to work on it.

I still think synthetic buildPlatform is the long-term fix, getting `strictDeps` on by default is a good first step towards that.
