From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: spamassassin
Date: Mon, 14 Jul 2025 13:31:07 +0000
Message-ID: <401737.c3069631182@nixpkgs.nixlore.dev>
In-Reply-To: <401737@nixpkgs.nixlore.dev>
References: <401737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401737#issuecomment-3069631182
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Comparing closure hashes didn't help unfortunately—they are the same

Just checking: you definitely compared _output_ hashes, right? Not just the input hashes in the store path names?

> AFAIK the sandboxing is enabled by default on Linux systems, but what are its caveats? Can it leak the external environment in a non-deterministic way because Hydra is able to build the package from time to time?

The sandbox can't catch everything. You might have racy build parallelism bugs, non-reproducibility due to time checks, different CPU features detected — all kinds of things.
