From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: keepassxc on Darwin (`error: use of undeclared identifier 'NSAppearanceNameDarkAqua'`)
Date: Sun, 22 Oct 2023 23:05:53 +0000
Message-ID: <262795.c1774225092@nixpkgs.nixlore.dev>
In-Reply-To: <262795@nixpkgs.nixlore.dev>
References: <262795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262795#issuecomment-1774225092
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wrapGAppsHook` apparently brings a lot of frameworks from 10.12. I guess a solution would be to filter all paths with `apple-framework` but without `11.0.0` in `NIX_CFLAGS_COMPILE`.
