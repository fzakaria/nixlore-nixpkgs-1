From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: use CARGO_BUILD_RUSTFLAGS
Date: Wed, 18 Oct 2023 09:50:05 +0000
Message-ID: <261727.c1768087960@nixpkgs.nixlore.dev>
In-Reply-To: <261727@nixpkgs.nixlore.dev>
References: <261727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261727#issuecomment-1768087960
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will work on cargo based rust projects (which are by far the majority), but will (AFAICT) not work for meson which can also compile rust (e.g. mesa's rusticl).

Tbh it seems weird to me that this one flag is supposed to just enable debug symbols for all kinds of build systems. Imo this really should be up to individual builders like `buildRustPackage` to implement.

I think all this flag should really do is run strip on the outputs and move debug symbols into its own file.
