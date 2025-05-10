From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-netlib: pin boost to 186, unbreak on darwin
Date: Sat, 10 May 2025 00:30:20 +0000
Message-ID: <405480.c2868145340@nixpkgs.nixlore.dev>
In-Reply-To: <405480@nixpkgs.nixlore.dev>
References: <405480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405480#issuecomment-2868145340
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Assuming you've included patch in-repo because it needed alteration?

Yes, that’s correct. The upstream patch targets `libs/network/src/server_request_parsers_impl.cpp`, but in version 0.13.0-final, the relevant code is still in `boost/network/protocol/http/server/impl/parsers.ipp`. Therefore, I had to manually backport the patch.

https://github.com/cpp-netlib/cpp-netlib/blob/cpp-netlib-0.13.0-final/libs/network/src/server_request_parsers_impl.cpp#L10

> (the preference is submitting it upstream and fetchpatch'ing it)

Our patch is specific to version 0.13.0-final. As far as I know, this issue [has already been addressed in the upstream main branch](https://github.com/cpp-netlib/cpp-netlib/blob/552ce94bd91c055f11ba524adf0ca0712063d711/libs/network/src/server_request_parsers_impl.cpp#L15), so this is essentially a backport and doesn’t need to be submitted upstream.
