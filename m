From: "CarterLi" <CarterLi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fastfetch: reduce hard dependencies
Date: Sat, 26 Apr 2025 04:26:29 +0000
Message-ID: <401717.c2831830135@nixpkgs.nixlore.dev>
In-Reply-To: <401717@nixpkgs.nixlore.dev>
References: <401717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401717#issuecomment-2831830135
X-GitHub-Login: CarterLi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I think the `postInstall` could be removed, saving a significant bit. It inexplicably sets `LD_LIBRARY_PATH` ever since the init PR (#241997) but this should never be necessary if correctly linked.

Fastfetch makes heavy use of dlopen. That is why these deps are soft deps instead of hard deps. Setting LD_LIBRARY_PATH seems to be necessary for nix because of its non-standard path stucture
