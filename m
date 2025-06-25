From: "aabizri" <aabizri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't create any project in UnityHub
Date: Wed, 25 Jun 2025 16:21:55 +0000
Message-ID: <419634.c3005389324@nixpkgs.nixlore.dev>
In-Reply-To: <419634@nixpkgs.nixlore.dev>
References: <419634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419634#issuecomment-3005389324
X-GitHub-Login: aabizri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably has the same cause as #418655. Namely, `libxml2` got updated to 2.14, fixing some security issues on the way (#396195), but that upgrade breaks ABI compatibility (see [the release notes](https://discourse.gnome.org/t/libxml2-2-14-0-released/28025)).

The SONAME has been bumped from `libxml2.so.2` to `libxml2.so.16`, which means that they are incompatible. Open source software could be recompiled but nonfree software like the Unity Editor still expects to encounter the `libxml2.so.2` SONAME and it fails there.

Not really sure where to go from there. Maybe the Unity Editor doesn't hit the ABI changes and thus it wouldn't be a problem to simply redirect the shared library for it (using a symlink).
