From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: modrinth-app
Date: Sat, 17 Aug 2024 21:14:03 +0000
Message-ID: <335450.c2294987433@nixpkgs.nixlore.dev>
In-Reply-To: <335450@nixpkgs.nixlore.dev>
References: <335450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335450#issuecomment-2294987433
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the log on desktop now, this isn't actually a `modrinth-app` build failure, but rather one in our dependencies

> error: builder for '/nix/store/f1x7w9gf00cvbz2v64wd20hm7yx27c4c-tauri-1.7.1.drv' failed with exit code 101;

This was fixed in #334771, however that PR seems to have *actually* broken the `modrinth-app` package due to it bumping the dependency to an unsupported version. #335334 should fix all of this mess (fingers crossed)
