From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-update: remove nixpkgs-fmt
Date: Fri, 30 Aug 2024 10:55:06 +0000
Message-ID: <338296.c2320838994@nixpkgs.nixlore.dev>
In-Reply-To: <338296@nixpkgs.nixlore.dev>
References: <338296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338296#issuecomment-2320838994
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn’t this add `nixfmt-rfc-style` as its replacement?

I would not make it a runtime dependencies, users would have to install nixfmt themself if they want to use this feature. GHC blows up your build closure quite a bit and also hurts portability as of now. The `--format` feature is not so widely used to justify the inclusion by default. Often enough it is desirable to decouple formatting and updates anyway into different commits.
