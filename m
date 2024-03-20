From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] Avoid top-level `with` in `pkgs/development`
Date: Wed, 20 Mar 2024 15:46:36 +0000
Message-ID: <297289.c2009893061@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289#issuecomment-2009893061
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does _not_ correspond to the previous semantics – otherwise this change would be pointless. With this change the “imported” symbols will shadow existing symbols of the same name when they didn't before. It needs to be verified that this isn't the case anywhere. Notably, the other approach wouldn't have this problem (but the inflated diff you mention).

Yeah, this change in meaning is exactly the point of this pr, isn’t it? I think both approaches need to verify that no shadowing is happening. In the one approach we need to check that no inherit statement introduces shadowing in the other approach we need to check that we nowhere use `bar.foo` even though there is also `foo` in scope. The inherit statement has the slight advantage that we only need to check it for that statement while in theory the qualified approach needs to be checked at every usage site.
