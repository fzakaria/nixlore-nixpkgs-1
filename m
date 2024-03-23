From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: awscli2
Date: Sat, 23 Mar 2024 02:41:28 +0000
Message-ID: <298023.c2016316704@nixpkgs.nixlore.dev>
In-Reply-To: <298023@nixpkgs.nixlore.dev>
References: <298023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298023#issuecomment-2016316704
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like upstream may be trying to avoid this version too for now, they made [this change](https://github.com/aws/aws-cli/commit/1fb4dacc44cf09be53fe73cd29fd955a2a331fb7) recently pinning it to `<=2.8.2`.
Overriding the `python-dateutil` package to use `2.8.2` (and adding a substitution for `distro`'s version string and some test weirdness) seems to let it build -- @anthonyroussel maybe just worth doing that in your upgrade PR?
