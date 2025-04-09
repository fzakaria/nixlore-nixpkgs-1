From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor: does not respect postPatch.
Date: Wed, 09 Apr 2025 12:13:33 +0000
Message-ID: <397337.c2789497395@nixpkgs.nixlore.dev>
In-Reply-To: <397337@nixpkgs.nixlore.dev>
References: <397337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397337#issuecomment-2789497395
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, there is `depsExtraArgs` which can be used to pass additional stuff to the underlying fetcher.

I don't really like the API, though.
The most flexible way is to set `cargoDeps = rustPlatform.fetchCargoVendor { ... }` and pass in whatever you'd like.

I would like to improve the dev experience though
