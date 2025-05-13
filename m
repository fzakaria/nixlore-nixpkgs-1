From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixf-diagnose: init at 0.1.2
Date: Tue, 13 May 2025 06:58:43 +0000
Message-ID: <406649.c2875271935@nixpkgs.nixlore.dev>
In-Reply-To: <406649@nixpkgs.nixlore.dev>
References: <406649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406649#issuecomment-2875271935
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not about "linting" vs "formatting". It's about "how to run this tool". `treefmt` might have a `fmt` in its name, but that's not important. It is a great tool to run all tools that work with code statically - both formatters and linters.

We already run `nixfmt`, `keep-sorted`, `editorconfig-checker` and `actionlint` via treefmt. Some of them are purely formatters, some of them are purely linters, and some are inbetween.

We want to provide a good UX for developers. And thus, we need very few entrypolnts to the tooling that every PR must conform to. Users can run all the static analysis tools locally via a single `treefmt` call - and are told to do so when CI fails.
