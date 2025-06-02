From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildOctavePackage: add passthru tests
Date: Mon, 02 Jun 2025 01:05:43 +0000
Message-ID: <411718.c2928257084@nixpkgs.nixlore.dev>
In-Reply-To: <411718@nixpkgs.nixlore.dev>
References: <411718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411718#issuecomment-2928257084
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use Matlab or Octave enough to know the exact effects anymore. I have not done any signal processing work in quite some time, so I haven't touched these tools for nearly 3 years.

Honestly, I have no idea which would be better. The documentation for Octave's `pkg` command is pretty sparse, particularly for the `test` subcommand. Also, I cannot find a package that is not marked as broken that has failing tests (mostly because I'm too lazy to go find one) and check what the `$?` of the `octave-cli` invocation is.

My recommendation is to use `grep` on a `FAIL` line. Also, don't just `grep` for the final fail, but also make sure we match against the individual file `fail`ures. That way we get a non-zero exit code when we match and we can see exactly which files failed their tests.
