From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Sat, 27 Sep 2025 23:25:08 +0000
Message-ID: <417048.c3342109933@nixpkgs.nixlore.dev>
In-Reply-To: <417048@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#issuecomment-3342109933
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really getting anywhere, and I can't really spare more time to sink into this at the moment. Best I can tell you so far is that nodejs (and patching the shebangs that reference it) is required for building keytar during [dependency installation](https://github.com/NixOS/nixpkgs/blob/e643668fd71b949c53f8626614b21ff71a07379d/pkgs/by-name/jo/joplin-desktop/package.nix#L137). It looks like element-desktop builds keytar using nix and [symlinks it into node_modules](https://github.com/NixOS/nixpkgs/blob/e643668fd71b949c53f8626614b21ff71a07379d/pkgs/by-name/el/element-desktop/package.nix#L95). I could not easily get the same to work for joplin-desktop, but maybe that way it could be avoided to pull in nodejs.
