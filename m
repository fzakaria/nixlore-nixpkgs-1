From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xserver: keyboard compilation relies on the presence of `/bin/sh`
Date: Thu, 26 Jun 2025 08:21:33 +0000
Message-ID: <419829.c3007624947@nixpkgs.nixlore.dev>
In-Reply-To: <419829@nixpkgs.nixlore.dev>
References: <419829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419829#issuecomment-3007624947
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/bin/sh` is used by anything that calls `system()` or `popen()`. So, you'll have a hard time without it.
For the X.org server specifically, I see that `system()` has been reimplemented for portability: this means it's actually possible to replace `/bin/sh` with something like `pkgs.runtimeShell` during the build. In general, the only way is to patch the C standard library. See: https://github.com/NixOS/nixpkgs/issues/1424
