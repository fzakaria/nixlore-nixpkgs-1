From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 2.3.5 -> 2.3.6, fix tests
Date: Tue, 17 Jun 2025 18:15:56 +0000
Message-ID: <416177.c2981364681@nixpkgs.nixlore.dev>
In-Reply-To: <416177@nixpkgs.nixlore.dev>
References: <416177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416177#issuecomment-2981364681
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, from what I could find, the SIGSEGV problem was solved in https://github.com/denoland/deno/pull/22152. Then, with https://github.com/denoland/deno/pull/22308 and https://github.com/denoland/deno/pull/22369, the `unsafe_use_unprotected_platform` was still being applied to `deno_core` in tests. Finally, with https://github.com/denoland/deno/pull/27688, the `unsafe_use_unprotected_platform` feature was removed in `deno_core` and it wasn't added again, effectively reverting https://github.com/denoland/deno/pull/22152. It doesn't look like something we can fix from nixpkgs without applying a patch to the Cargo.toml file...
