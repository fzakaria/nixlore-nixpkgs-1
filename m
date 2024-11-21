From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tk: fix x64 darwin build
Date: Thu, 21 Nov 2024 06:15:22 +0000
Message-ID: <357765.c2490162827@nixpkgs.nixlore.dev>
In-Reply-To: <357765@nixpkgs.nixlore.dev>
References: <357765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357765#issuecomment-2490162827
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This came up in #357222 – might be better to just use the macOS 11 SDK for Tk across the board and drop the condition?
> 
> sure. this change probably breaks tk-8_5 anyway. will remove condition, and build tk-8_5, tk-9 and tk-8_6.

ok. tk-9_0 builds but tcl-8_5 fails due to a compile error so left as broken -- it's trying to typedef ptrdiff_t to an int which seems bad given that it should be 64 bits so there might be other issues.
