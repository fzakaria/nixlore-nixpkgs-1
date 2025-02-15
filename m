From: "gen740" <gen740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang++ --print-file-name does not find libc++.modules.json with libcxxStdenv which is used by Cmake to enable std module support
Date: Sat, 15 Feb 2025 13:30:13 +0000
Message-ID: <370217.c2660926816@nixpkgs.nixlore.dev>
In-Reply-To: <370217@nixpkgs.nixlore.dev>
References: <370217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370217#issuecomment-2660926816
X-GitHub-Login: gen740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you prefer not to patch CMake, I’ve found another workaround for this issue.
Check out [this repository](https://github.com/gen740/NixCmakeImportStd).

The key trick is to pass `-B<path/to/libc++>/lib` to `NIX_CFLAGS_COMPILE`.
