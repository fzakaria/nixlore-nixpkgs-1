From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: fix compilation to static hosts
Date: Sun, 29 Jun 2025 22:02:21 +0000
Message-ID: <420469.c3017175152@nixpkgs.nixlore.dev>
In-Reply-To: <420469@nixpkgs.nixlore.dev>
References: <420469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420469#issuecomment-3017175152
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well the version that got committed doesn't actually fix `pkgsStatic.openssh`. turns out `lib.optionalString ...` isn't lazy enough to prevent `${libredirect}"` from being evaluated on static builds. but it doesn't break the native build either, so ¯\_(ツ)_/¯
