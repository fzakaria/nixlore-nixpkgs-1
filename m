From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.ratarmountcore
Date: Mon, 04 Mar 2024 11:32:26 +0000
Message-ID: <293196.c1976376259@nixpkgs.nixlore.dev>
In-Reply-To: <293196@nixpkgs.nixlore.dev>
References: <293196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293196#issuecomment-1976376259
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that only the rapidgzip backend got updated but not ratarmountcore. Either downgrade rapidgzip or update ratarmountcore to 0.6.3 if possible. I'll have to see to get the latter update merged, it seems the auto-update bot does not work for ratarmountcore. This should fix the `Detected Python finalization from running rapidgzip thread.` and `terminate called without an active exception` output.

I have no idea about the last 2 error lines. I cannot reproduce it with nix 2.16.1 on Ubuntu. The command `nix run nixpkgs#ratarmount -- --version` runs fine:

```
ratarmount 0.14.1
ratarmountcore 0.6.0

System Software:

Python 3.11.8
FUSE 2.9.9
libsqlite3 3.45.1

Compression Backends:

indexed_bzip2 1.6.0
rapidgzip 0.12.1
indexed_gzip 1.8.7
xz 0.5.0
indexed_zstd 1.1.3
rarfile 4.1
```
