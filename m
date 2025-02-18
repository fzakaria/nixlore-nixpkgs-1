From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need help resolving node-gyp issue for new package (scrypted)
Date: Tue, 18 Feb 2025 20:32:08 +0000
Message-ID: <372605.c2666870488@nixpkgs.nixlore.dev>
In-Reply-To: <372605@nixpkgs.nixlore.dev>
References: <372605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372605#issuecomment-2666870488
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the log, the issue seems to come from `@scrypted/node-pty` where the first error is

```
Call to 'node -p "require('node-addon-api').targets"' returned exit status 1 while in binding.gyp. while trying to load binding.gyp
```

That seems to be confirmed by https://github.com/scryptedapp/node-pty/blob/9185a7cd0560b509b48db570f17b52b05479b59b/binding.gyp#L5

So if I had the issue, I would now try to build `@scrypted/node-pty` directly to see if it work ~by providing it `node-addon-api` package during build~ (I'm surprise that `buidNpmPackage` do not work here 🤷 maybe that would require patching `binding.gyp` to set the correct path for `node-addon-api` package 🤔)
