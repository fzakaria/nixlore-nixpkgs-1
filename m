From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mkYarnPackage`: run `yarn --offline build` in `buildPhase`? Also, avoid IFD when `packageJSON = src + "/package.json"`
Date: Mon, 18 Mar 2024 09:44:46 +0000
Message-ID: <296856.c2003357754@nixpkgs.nixlore.dev>
In-Reply-To: <296856@nixpkgs.nixlore.dev>
References: <296856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296856#issuecomment-2003357754
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I see. Thanks! It still a bit weird because both documentation doesn't mention `packageJSON` at all, and the default value of this argument is `src + "/package.json"`. So you'd expect stuff would work for standard packages with the default arguments...

It's also a big difference from `buildNpmPackage` right? `buildNpmPackage` reads `package.json` during evaluation in via `jq`, and not with Nix, which makes it possible for it to avoid IFD right?
