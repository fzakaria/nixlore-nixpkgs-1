From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.gobject-introspection
Date: Fri, 07 Feb 2025 20:33:24 +0000
Message-ID: <380008.c2644071004@nixpkgs.nixlore.dev>
In-Reply-To: <380008@nixpkgs.nixlore.dev>
References: <380008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380008#issuecomment-2644071004
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gobject-introspection is known to have issues building statically, see e.g. https://github.com/NixOS/nixpkgs/pull/260690. As in that PR, we just try to disable gobject-introspection support when in a pkgsStatic context. It looks like you're trying to build `fastfetch`, which doesn't directly depend on it - so if you can figure out why gobject-introspection is in the dependency graph of fastfetch, perhaps we can similarly disable it to get this build working.
