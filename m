From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sile: 0.14.17 -> 0.15.5
Date: Mon, 04 Nov 2024 11:12:25 +0000
Message-ID: <353607.c2454434919@nixpkgs.nixlore.dev>
In-Reply-To: <353607@nixpkgs.nixlore.dev>
References: <353607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353607#issuecomment-2454434919
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This arrangement makes sense to me and I'm happy to mirror it in the upstream Flake. I was just unhappy with the random collection of lists that were appended as-they-happened instead of in *some* logical order.

> Waiting @alerque for your response on where to put the manual. I suggest copying it manually to `$out/share/doc/sile/manual.pdf`, but perhaps you'd like to put more files there from the `documentation` directory..

It looks like running `install documentation/sile.pdf ...` manually is the only realistic way right now. It's basically the only documentation artifact I'd include for now. The `make install-pdf` target used to work but seems to have broken when I reorganized docs related targets for generated Rust API docs, Lua API docs, etc. I can fix that upstream, and also someday it might make sense to include those in a special derivation output and wrap `make install-html` or similar, but for now we just are not installing any documentation automatically. And I think that's fine for most distro packaging scenarios.
