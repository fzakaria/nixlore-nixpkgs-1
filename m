From: "averagebit" <averagebit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sst: init at 0.0.246
Date: Sun, 31 Mar 2024 13:35:38 +0000
Message-ID: <300478.c2028743132@nixpkgs.nixlore.dev>
In-Reply-To: <300478@nixpkgs.nixlore.dev>
References: <300478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300478#issuecomment-2028743132
X-GitHub-Login: averagebit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current implementation of `sst` is installing the `bun` executable in a predefined path and is ignoring executables available in the `$PATH`, which in turn makes `sst` commands that depend on `bun` fail due to it looking for dynamically linked libraries. An environment variable `NO_BUN` has been implemented to optionally disable the `bun` dependency, which resolves that issue by using the locally installed `npm` instead. I'm not sure what the best approach to deal with that would be.

Relevant:
https://github.com/sst/sst/issues/4857
