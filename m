From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Wed, 21 May 2025 21:41:39 +0000
Message-ID: <406740.c2899314055@nixpkgs.nixlore.dev>
In-Reply-To: <406740@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#issuecomment-2899314055
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 21/05/2025 21.38, Connor Baker wrote:
> wouldn't Nix fail when serializing `cuda_variant` since there's no default?


Here's the trick: we never serialize it! We only *de*-serialize it,
lazily. And we only ever access it when `options._recurseForTags.isDefined`
