From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix search` prints warnings due to deprecated package sets
Date: Fri, 16 May 2025 19:33:52 +0000
Message-ID: <407398.c2887528141@nixpkgs.nixlore.dev>
In-Reply-To: <407398@nixpkgs.nixlore.dev>
References: <407398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407398#issuecomment-2887528141
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you be able to review a PR if I submit one, please?

Yep, happily, and sorry for doing it somewhat sloppily to begin with; I forgot about this `nix search` misfeature. We also want `darwin.apple_sdk_11_0.callPackage` to produce warnings; that’s a function rather than a derivation, but adding a manual standard warning there should work fine. It’s okay if it’s a bit ugly, since this is all going away soon anyway and the attribute hierarchy isn’t that complicated.

> I guess this means that potentially the context of "this is related to `apple_sdk_11_0`/`apple_sdk_12_3`" might get lost, hm.

Hopefully we can just pass down the version or attribute name so that it identifies itself by the full attribute path.
