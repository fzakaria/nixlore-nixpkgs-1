From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: use pandoc 3.5
Date: Thu, 21 Nov 2024 08:50:09 +0000
Message-ID: <357687.c2490410228@nixpkgs.nixlore.dev>
In-Reply-To: <357687@nixpkgs.nixlore.dev>
References: <357687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357687#issuecomment-2490410228
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two remarks. Both are not blockers from my point of view, but you might wanna fix it. Besides that, if compiles ship it.

1. I don’t see a reason why you need the pandoc-lua-engine_0_3_3 overrideScope standalone on the toplevel. The trick with overrideScope is that it works transitively so you can do all overrides within the pandoc-cli override.

2. The previous version of this PR had a decent amount of code concerned with reducing the closure size of the resulting package. I don’t know, but since the pandoc-cli-_… doesn’t have that by default. I’d estimate the closure size to be about 4GB bigger. Required to fix this would be a combo of enableSeperatebinOutputs/justStaticExecutables + running remove-references-to in postInstall.
