From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.cli.toGNUCommandLine: incorrect/inconsistent behavior
Date: Sun, 04 May 2025 20:26:33 +0000
Message-ID: <404121.c2849403198@nixpkgs.nixlore.dev>
In-Reply-To: <404121@nixpkgs.nixlore.dev>
References: <404121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404121#issuecomment-2849403198
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, I edited my comment.
I maintain that the default behavior of `toGNUCommandLine` should conform to how GNU tools interpret them, and `optionValueSeparator` does not solve this particular problem. `toGNUCommandLine` is supposed to be used for short and long options simultaneously, but `optionValueSeparator = "="` does not work for short options, and `optionValueSeparator = ""` does not work for long options.
