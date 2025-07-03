From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: Provide libpcap.so.0.8 symlink for compatibility with debian software
Date: Thu, 03 Jul 2025 19:05:20 +0000
Message-ID: <416540.c3033330741@nixpkgs.nixlore.dev>
In-Reply-To: <416540@nixpkgs.nixlore.dev>
References: <416540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416540#issuecomment-3033330741
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz my idea here is just to reduce the amount of future headaches if a less-experienced developer tries to port a debian package. Maybe something else would be more suitable here. For example, we could:

* Provide a separate package with a symlink - we don't touch this package, but searching for `libpcap.0.8` in nixpkgs would route someone to the workaround
* Somehow in autopatchelf print a message, that `libpcap.so.0.8` was not found, but maybe manually patching in `libpcap.so.2` would help, because it is known that some binaries use it like that
