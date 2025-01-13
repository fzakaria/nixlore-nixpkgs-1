From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/cli: add wrappingValueString option to `toGNUCommandLineShell`
Date: Mon, 13 Jan 2025 22:09:26 +0000
Message-ID: <373332.c2588325972@nixpkgs.nixlore.dev>
In-Reply-To: <373332@nixpkgs.nixlore.dev>
References: <373332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373332#issuecomment-2588325972
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I understand your point now. 

While `escapeShellArgs` would properly escape this input: `[ "--foo" "bar" ]`, it *wouldn't* escape this input: `[ "--foo=bar" ]`. If a program only accepts command line arguments via the `=` syntax (something I've experienced), and you need to escape the option's value, I don't know of a clean way to do that currently via escaping functions. 

If you'd like, I can clarify this in the documentation.
