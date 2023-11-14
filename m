From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clickhouse: 23.3.13.6 -> 23.10.3.5
Date: Tue, 14 Nov 2023 21:10:56 +0000
Message-ID: <267033.c1811316627@nixpkgs.nixlore.dev>
In-Reply-To: <267033@nixpkgs.nixlore.dev>
References: <267033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267033#issuecomment-1811316627
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding `darwin.libpthread` might fix it.

This (and variations of it) was some of the things I tried, as well as dropping the `find_package(Threads REQUIRED)` line, but unfortunately none of it worked. cc @NixOS/darwin-maintainers.

https://github.com/ClickHouse/ClickHouse/issues/49892#issuecomment-1549203333 mentions the same log output, but in a different context (and not even clear if on Darwin).

--

The new version brings a lot of improvements, and I'm not sure how popular running clickhouse on darwin is. I'm tempted to drop Darwin from the list of supported platforms for this PR - it shouldn't block other platforms and people could still revert to an old nixpkgs checkout.
