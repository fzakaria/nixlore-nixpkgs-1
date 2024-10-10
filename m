From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: heimdal
Date: Thu, 10 Oct 2024 15:41:29 +0000
Message-ID: <347616.c2405467521@nixpkgs.nixlore.dev>
In-Reply-To: <347616@nixpkgs.nixlore.dev>
References: <347616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347616#issuecomment-2405467521
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Some observations, maybe relevant)

I was looking at the upstream diff yesterday and nothing specific popped up for me as the culprit except maybe https://github.com/heimdal/heimdal/commit/408a62a7b4218cd8d3079d11b22d09864cb47735 which talks about MacOS build issues and introduces a new `--with-mitdb` configure script argument. That said, I tried to play with it myself yesterday but had no luck (but I may have missed something).

The code in question has these includes:

https://github.com/heimdal/heimdal/blob/fd2d434dd375c402d803e6f948cfc6e257d3facc/lib/hdb/db.c#L36-L42

What I observe in the build env is that neither `HAVE_DB_H` nor `HAVE_DB_185_H` are defined, which probably explains why no `struct DB` definition is seen by the compiler. There's also a `include/config.h` that is generated during the configurePhase that contains `#undef`s for these, but I couldn't figure out how to bend configure script.
