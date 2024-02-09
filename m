From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: 8.5.0 -> 8.6.0, build with libpsl
Date: Fri, 09 Feb 2024 13:58:44 +0000
Message-ID: <285295.c1935981967@nixpkgs.nixlore.dev>
In-Reply-To: <285295@nixpkgs.nixlore.dev>
References: <285295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285295#issuecomment-1935981967
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libpsl depends on libunistring and libidn2.  Static libraries don't embed dependency information, so you have to use some out-of-band mechanism to find their dependencies; usually libtool or pkg-config.  curl is not using pkg-config to find libpsl, so it doesn't pick up the dependencies.
