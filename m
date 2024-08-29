From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libuv
Date: Thu, 29 Aug 2024 06:41:08 +0000
Message-ID: <338114.c2316827647@nixpkgs.nixlore.dev>
In-Reply-To: <338114@nixpkgs.nixlore.dev>
References: <338114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338114#issuecomment-2316827647
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at log outputs from tests:
```
not ok 115 - fs_utime_round
# exit code 134
# Output from process `fs_utime_round`:
# Assertion failed in test/test-fs.c on line 864: `st_atim == atime` (-14245435.955033 == -14245440.250000)
```
I have my `/` mounted as a Bcachefs with the `relatime` parameter, will try removing that.
