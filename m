From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ezstream: 0.6.0 -> 1.0.2
Date: Fri, 09 May 2025 18:29:25 +0000
Message-ID: <400675.c2867567798@nixpkgs.nixlore.dev>
In-Reply-To: <400675@nixpkgs.nixlore.dev>
References: <400675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400675#issuecomment-2867567798
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think OfBorg only eval, and does not build / tests.
On aarch64-darwin, I got 13 test pass and 1 fail:
```
==========================================
   ezstream 1.0.2: tests/test-suite.log
==========================================

# TOTAL: 14
# PASS:  13
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: check_playlist
====================

Running suite(s): Playlist
May  9 17:29:31  check_playlist[10635] <Error>: nonexistent.txt: No such file or directory
May  9 17:29:31  check_playlist[10635] <Error>: ./playlist-bad.txt[1]: file or path name too long
May  9 17:29:31  check_playlist[10635] <Error>: ./playlist-bad2.txt[1]: file or path name too long
May  9 17:29:31  check_playlist[10636] <Error>: nonexistent.sh: No such file or directory
May  9 17:29:31  check_playlist[10636] <Error>: ./playlist.txt: not an executable program
./play-bad.sh: line 3: echo: write error: Broken pipe
May  9 17:29:34  check_playlist[10636] <Error>: ./play-bad.sh: output too long
66%: Checks: 3, Failures: 0, Errors: 1
check_playlist.c:84:E:Playlist:test_playlist_program:0: (after this point) Test timeout expired
FAIL check_playlist (exit status: 1)
```
I guess this is not a big issue, and we could ignore the `check_playlist` test on darwin.
