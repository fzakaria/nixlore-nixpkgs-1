From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-terminal-bin: init at 1.0.223
Date: Wed, 21 May 2025 11:00:30 +0000
Message-ID: <408724.c2897524190@nixpkgs.nixlore.dev>
In-Reply-To: <408724@nixpkgs.nixlore.dev>
References: <408724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408724#issuecomment-2897524190
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Couldn't you just wrap the asar file in `${electron}/bin/electron` to use a reasonably new version?
> 
> I will have a try. Currently, `node-pty` is unhappy with newer electron distributions as they require node version > 128. Will seek for a workaround if appliable.

After toughly test, I believe it is not feasible to do that for now:
1. There are many native modules that are statically linked to older `nodejs`. Wrap all of them basically means compile everything and it is too hard to maintain.
2. Upstream is still using [electron 32](https://github.com/Eugeny/tabby/blob/7ac85a329ed7165d81190d9ba46c016942194dd2/package.json#L42) even in `main` branch. Forcefully link everything to newer electron may cause more breakages.

So I would like to keep this PR as-is.
