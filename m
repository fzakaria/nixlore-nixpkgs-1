From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misskey: fix darwin build
Date: Sun, 25 Aug 2024 07:40:46 +0000
Message-ID: <336087.c2308716905@nixpkgs.nixlore.dev>
In-Reply-To: <336087@nixpkgs.nixlore.dev>
References: <336087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336087#issuecomment-2308716905
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's not fully fixing x86_64, I get a different error:

```
misskey-x86_64-darwin> /nix/store/p89f52rwjz8h9ik440z25nhwj67210jq-libcxx-16.0.6-dev/include/c++/v1/new:355:14: error: no member named 'aligned_alloc' in the global namespace
misskey-x86_64-darwin>     return ::aligned_alloc(__alignment, __size > __rounded_size ? __size : __rounded_size);
misskey-x86_64-darwin>            ~~^
misskey-x86_64-darwin> 1 error generated.
```

I believe this is because the x86_64 darwin stdenv is stuck at the 10.12 SDK, although [it's changing soon](https://discourse.nixos.org/t/on-the-future-of-darwin-sdks-or-how-you-can-stop-worrying-and-put-the-sdk-in-build-inputs/50574), so I'd rather merge this for fixing at least aarch64-darwin
