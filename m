From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli: init at 1.0.4
Date: Sun, 02 Feb 2025 20:49:53 +0000
Message-ID: <378111.c2629549826@nixpkgs.nixlore.dev>
In-Reply-To: <378111@nixpkgs.nixlore.dev>
References: <378111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378111#issuecomment-2629549826
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That one test failure:
> ---- developer::tests::test_text_editor_write_and_view_file stdout ----
> thread 'developer::tests::test_text_editor_write_and_view_file' panicked at crates/goose-mcp/src/developer/mod.rs:159:43:
> should have a current working dir: Os { code: 2, kind: NotFound, message: "No such file or directory" }
> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

It's not liking the nix sandbox. Since it's only one test, I wouldn't try to give it a working directory for that one, I would just disable it.
