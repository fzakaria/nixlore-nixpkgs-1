From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: fix cross-compile with python
Date: Fri, 29 Dec 2023 21:51:30 +0000
Message-ID: <275731.c1872354586@nixpkgs.nixlore.dev>
In-Reply-To: <275731@nixpkgs.nixlore.dev>
References: <275731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275731#issuecomment-1872354586
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I don't know ldflags/includes what we have in python.

The output of `python-config.py --ldflags` is almost matched by `$PKG_CONFIG --libs --static python3-embed` which for some reason misses `-lm`. But I'm not sure whether we really need anything other than python itself (i.e. `$PKG_CONFIG --libs python3-embed`), which should be already handled by `cc-wrapper`.

To add to the confusion `gdb` vendors an old version of `python-config.py` and works around a bug https://github.com/python/cpython/issues/54321 that is long since fixed upstream.
