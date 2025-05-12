From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: install C.utf8 into locale dir instead of archive
Date: Mon, 12 May 2025 14:57:27 +0000
Message-ID: <382522.c2872916628@nixpkgs.nixlore.dev>
In-Reply-To: <382522@nixpkgs.nixlore.dev>
References: <382522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382522#issuecomment-2872916628
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems we should teach Nix's `glibc` to look in `/usr/lib/locale`, just like the OS `glibc` would do. Having it traverse both system and Nix-specific paths for locale information seems incorrect. Setting Makeflag `complocaledir=/usr/lib/locale` in `glibc` seems to have this effect, but I didn't do rigorous testing.
