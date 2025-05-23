From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python314: add zstd dependency
Date: Fri, 23 May 2025 22:34:52 +0000
Message-ID: <409307.c2905947602@nixpkgs.nixlore.dev>
In-Reply-To: <409307@nixpkgs.nixlore.dev>
References: <409307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409307#issuecomment-2905947602
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium Indeed, `pkg-config` was missing on Darwin. I have now enabled it on all platforms for Python 3.14 onward. My first attempt unintentionally caused a massive rebuild, which was unnecessary, so now it's guarded behind a conditional. I now also understand that ordering of inputs matters! :grin:

Confirmed works now on Darwin ([ref](https://github.com/Zaczero/starlette-compress/actions/runs/15220286114/job/42814543600)):

```log
checking for stdlib extension module _zstd... yes
```
