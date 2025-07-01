From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pypy
Date: Tue, 01 Jul 2025 21:41:45 +0000
Message-ID: <419942.c3025623956@nixpkgs.nixlore.dev>
In-Reply-To: <419942@nixpkgs.nixlore.dev>
References: <419942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419942#issuecomment-3025623956
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case, the following does indeed work:

`pypy.override (y: { sqlite = sqlite.overrideAttrs (x: { configureFlags = x.configureFlags ++ ["--soname=legacy"];});})`

(I wonder if mentioning that this is no longer a mainly-musl problem will get anything anywhere upstream…)
