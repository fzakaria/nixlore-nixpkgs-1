From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-system-settings-unwrapped: Fix ICU >74 compat, back out of ICU 76
Date: Fri, 21 Feb 2025 18:25:32 +0000
Message-ID: <383769.c2675259078@nixpkgs.nixlore.dev>
In-Reply-To: <383769@nixpkgs.nixlore.dev>
References: <383769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383769#issuecomment-2675259078
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> did you end up looking into this by chance?

I only did now and was able to figure out what the problem for `pkgsStatic.postgresql` was - ICU is a C++ lib, but postgres didn't link against `libstdc++`. Upstream's suggestion seems to be to [not add libstdc++ in pkg-config](https://lists.freedesktop.org/archives/pkg-config/2016-August/001055.html) for that case, so from my perspective (postgres) all is good with ICU 76.

Still odd that Debian is reverting that commit.
