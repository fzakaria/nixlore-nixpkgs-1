From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: takes `passthru` and enhance overriding
Date: Sun, 02 Jun 2024 23:17:07 +0000
Message-ID: <294329.c2144053857@nixpkgs.nixlore.dev>
In-Reply-To: <294329@nixpkgs.nixlore.dev>
References: <294329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294329#issuecomment-2144053857
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just changed how we improve the `meta` specification from `<pkg>.overrideAttrs` to passing it down to the base fetcher.

`fetchFromGitHub` specifies its custom `meta.position`. Given that `meta.position` is currently not `<pkg>.overrideAttrs`-overridarble (#295907), it needs to be specified during the initial attribute specification of `stdenv.mkDerivation`.

Passing it down to the base fetcher also simplifies the implementation.
