From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: 0.78.0 -> 0.78.1, fix darwin build
Date: Sun, 03 Nov 2024 15:20:29 +0000
Message-ID: <353204.c2453464420@nixpkgs.nixlore.dev>
In-Reply-To: <353204@nixpkgs.nixlore.dev>
References: <353204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353204#issuecomment-2453464420
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd very much avoid conditional patches, as these commits are meant to be in the next release for all platforms.

It actually looks that `fast-float` is required on all platforms instead of `stdenv.cc.isClang`: https://gitlab.gnome.org/GNOME/vte/-/blob/master/meson.build?ref_type=heads#L694
