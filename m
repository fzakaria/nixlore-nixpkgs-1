From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: fix StartupWMClass/icon
Date: Thu, 16 Jan 2025 20:38:03 +0000
Message-ID: <373539.c2596844608@nixpkgs.nixlore.dev>
In-Reply-To: <373539@nixpkgs.nixlore.dev>
References: <373539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373539#issuecomment-2596844608
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you're right about substituteInPlace vs patch, because now that I think of it, I don't know what other, if any, system uses the desktop files. So would the substituteInPlace condition be `!isDarwin` or something else? Or check if the file exists at build time? But that leads to silent failures if the file is renamed...

But, let's find out what the StartupWMClass= value should be first, then I can update the implementation.
