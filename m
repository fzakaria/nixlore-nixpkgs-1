From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.systemd-boot.memtest86: only run when `memtest86plus` is available
Date: Mon, 19 Aug 2024 14:37:59 +0000
Message-ID: <335825.c2296741296@nixpkgs.nixlore.dev>
In-Reply-To: <335825@nixpkgs.nixlore.dev>
References: <335825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335825#issuecomment-2296741296
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apparently `mkIf` is not sufficient to gate the test, still getting this on the darwin (aarch64) community build-box:

> error: Package _memtest86+-7.00_ in /Users/nicoo/nixpkgs/pkgs/tools/misc/memtest86+/default.nix:31 is not available on the requested hostPlatform:

PS: solved with `optionalAttrs` instead.-
