From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyperscan: replace with `vectorscan`
Date: Sun, 26 Apr 2026 13:44:20 +0000
Message-ID: <310772.c4322161671@nixpkgs.nixlore.dev>
In-Reply-To: <310772@nixpkgs.nixlore.dev>
References: <310772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310772#issuecomment-4322161671
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The hyperscan python library would also support vectorscan, but our static vectorscan build is missing `libchimera.a`, which requires a dedicated pcre build from within vectorscan's build-system  to satisfy the [conditions](https://github.com/VectorCamp/vectorscan/blob/5b9c4e5678fb4e5669ec7f436ff84e5e88b4e84b/CMakeLists.txt#L211-L214). Wondering if maintainers can look into that @tnias @vlaci
- Pyperscan as an alternative Python library lacks documentation and has a different API surface. As such it is not a drop-in replacement.
- babeldoc only consumes python hyperscan, which would need to be untied from hyperscan itself.

That makes work on the vectorscan package and then on the hyperscan python package the only remaining tasks to resolve.
