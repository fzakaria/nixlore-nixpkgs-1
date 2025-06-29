From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: fix compilation to static hosts
Date: Sun, 29 Jun 2025 22:46:56 +0000
Message-ID: <420469.c3017227594@nixpkgs.nixlore.dev>
In-Reply-To: <420469@nixpkgs.nixlore.dev>
References: <420469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420469#issuecomment-3017227594
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm not really sure. the kind of eval failure `libredirect` is intentionally raising here causes a lot of trouble generally: i'd think a better fix could be found in changing the `libredirect` package, but i'm not wholly sure how.

maybe a `meta.broken` attribute on `libredirect` for static hosts, and then `openssh` & others can still be built by using `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1` until we work out the minutiae.
