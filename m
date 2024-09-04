From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc cleanups; fix CUDA build
Date: Wed, 04 Sep 2024 23:38:01 +0000
Message-ID: <339619.c2330326966@nixpkgs.nixlore.dev>
In-Reply-To: <339619@nixpkgs.nixlore.dev>
References: <339619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339619#issuecomment-2330326966
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > (avoids repeated lookups)
> 
> Whaaaaaat is that really a thing?

Yes, although truthfully you'd only see performance differences in super-frequently evaluated code (like `stdenv.mkDerivation`: https://github.com/NixOS/nixpkgs/pull/266886).

I personally do it because IMHO it's cleaner than repeatedly reaching into `lib`.
