From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: cargo test is now called with the same environment variables as cargo build
Date: Fri, 11 Oct 2024 07:50:21 +0000
Message-ID: <298108.c2406755427@nixpkgs.nixlore.dev>
In-Reply-To: <298108@nixpkgs.nixlore.dev>
References: <298108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298108#issuecomment-2406755427
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so indeed the culprit is `CARGO_BUILD_TARGET`, which changes the layout of the output directory. This is documented here: https://doc.rust-lang.org/cargo/guide/build-cache.html
