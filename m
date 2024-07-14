From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: limit threads used for compression step
Date: Sun, 14 Jul 2024 03:42:04 +0000
Message-ID: <319870.c2227184156@nixpkgs.nixlore.dev>
In-Reply-To: <319870@nixpkgs.nixlore.dev>
References: <319870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319870#issuecomment-2227184156
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this check `enableParallelInstalling`, and if disabled, serially run `fd`? i don't really see it documented anywhere in what situations it should be checked.

Not really. enableParallelBuilding is set on a package level unlike NIX_BUILD_CORES and also has a different purpose usually (work around broken build systems). If enableParallelBuilding was set to false, we would just hardcode 1 instead of making it conditionally.
