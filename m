From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: warp-terminal
Date: Thu, 14 Mar 2024 02:57:02 +0000
Message-ID: <295553.c1996300838@nixpkgs.nixlore.dev>
In-Reply-To: <295553@nixpkgs.nixlore.dev>
References: <295553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295553#issuecomment-1996300838
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like they updated the binary.
I have a cached copy so the build succeeds for me, but looking at the source, it seems that the download is not compressed. when i modify the hash to trigger a new download the source is compressed.

eg:
```console
# cached source with hash sha256-CI1bzdFles9XNvqmkyNq9zJBf4P6HF8QIo1FsSDydjQ=
$ nix-build -A warp-terminal.src
$ mv result cached-warp
$ file -L cached-warp
cached-warp: POSIX tar archive
# update hash to sha256-SZ4CR8KjGYIysuARGDmHcpFWavebqAIBhalWeRqh9C8=
$ nix-build -A warp-terminal.src
$ mv result new-warp
$ file -L new-warp
Zstandard compressed data (v0.8+), Dictionary ID: None
```

once i decompress the new-warp the contents are identical to cached one (sha256 sums match)
