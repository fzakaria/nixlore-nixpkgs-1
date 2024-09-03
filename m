From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sheldon: enable on unix platforms
Date: Tue, 03 Sep 2024 16:19:56 +0000
Message-ID: <339149.c2326937038@nixpkgs.nixlore.dev>
In-Reply-To: <339149@nixpkgs.nixlore.dev>
References: <339149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339149#issuecomment-2326937038
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This program looks specific to Unix shells (it is a shell plugin manager that supports Bash and Zsh), so it should probably be `lib.platforms.unix` rather than `lib.platforms.all`.~~ (Sorry, didn’t realize this had already been done…)

> @yasunori0418 We must ask the maintainers if they can maintain darwin. If not, you can help with this.

If it breaks on Darwin and pinging `@NixOS/darwin-maintainers` doesn’t get it fixed quickly, setting `broken = stdenv.isDarwin;` is more accurate than leaving it out of `platforms`.
