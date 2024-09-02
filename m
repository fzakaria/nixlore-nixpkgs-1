From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `stdenvAdapters.useMoldLinker` and `mold` is not working on Darwin
Date: Mon, 02 Sep 2024 10:51:03 +0000
Message-ID: <338970.c2324428110@nixpkgs.nixlore.dev>
In-Reply-To: <338970@nixpkgs.nixlore.dev>
References: <338970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338970#issuecomment-2324428110
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like mold has [no plans to support MacOS](https://github.com/rui314/mold/issues/1171#issuecomment-2019350145). I guess we can just throw if `stdenv.targetPlatform` is Darwin-based. I can make a PR a bit later. 
I also don't think that pulling `sold` to Nixpkgs would be a good idea, since it's not maintained properly anymore.
