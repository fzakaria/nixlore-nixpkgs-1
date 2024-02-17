From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 0.9.2 -> 0.10.0, python3Packages.sqlglot:20.9.0 -> 21.1, duckdb-engine: 0.9.2 -> 0.11.1
Date: Sat, 17 Feb 2024 06:02:08 +0000
Message-ID: <288913.c1949728172@nixpkgs.nixlore.dev>
In-Reply-To: <288913@nixpkgs.nixlore.dev>
References: <288913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288913#issuecomment-1949728172
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

figured out where the spurious KeyboardInterrupt was coming from -- `test_query_interruption`. the test was finishing too fast and the thread it spawned to interrupt it was sending a sigint to other unsuspecting tests. thought that the test was already disabled but mixed it up with `test_connection_interrupt`.
