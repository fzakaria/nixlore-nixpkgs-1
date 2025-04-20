From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove -nostdlibinc flag from clang when building for android-prebuilt
Date: Sun, 20 Apr 2025 12:45:34 +0000
Message-ID: <389028.r2780236991@nixpkgs.nixlore.dev>
In-Reply-To: <389028@nixpkgs.nixlore.dev>
References: <389028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389028#pullrequestreview-2780236991
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not knowing much about the android toolchain and how it is wired in nixpkgs, looks like a reasonable fix to me to get things working again at least.

The with `-nostdlibinc` nix cc wrapper assumes that it is feeding the stdlib paths into the compiler. If that's not the case, as appears here, then `-nostdinc` is not wanted.

Reviewed-by: pwaller <pwaller@users.noreply.github.com>
