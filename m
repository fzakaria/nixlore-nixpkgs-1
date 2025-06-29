From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pypy
Date: Sun, 29 Jun 2025 04:28:33 +0000
Message-ID: <419942.c3016292446@nixpkgs.nixlore.dev>
In-Reply-To: <419942@nixpkgs.nixlore.dev>
References: <419942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419942#issuecomment-3016292446
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I narrowed the cause of this down to #398702: I think what happened is that [SQLite stopped including SONAMEs in its shared libraries](https://sqlite.org/src/forumpost/9e1dd7ea6bd), but [`ctypes.util.find_library` assumes that shared libraries always have SONAMEs](https://github.com/python/cpython/issues/65821) (and PyPy basically copies CPython's implementation verbatim). [Since PyPy uses `cffi` for its `sqlite3` implementation](https://github.com/pypy/pypy/blob/py3.11/lib_pypy/_sqlite3_build.py), which uses `ctypes.util.find_library` internally, its `sqlite3` implementation is now broken as a result.

I'm not really sure what the right solution is. Ideally, this'd be fixed upstream, but in the worst-case scenario we can always just set `--soname=legacy` to put the soname back.
