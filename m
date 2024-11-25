From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: remove references also in CA-derivations
Date: Mon, 25 Nov 2024 17:39:05 +0000
Message-ID: <354451.c2498648029@nixpkgs.nixlore.dev>
In-Reply-To: <354451@nixpkgs.nixlore.dev>
References: <354451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354451#issuecomment-2498648029
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding of that PR is that it just addresses an infelicity where `disallowedReferences` pulls in a *build‐time* dependency. Rather, the issue with https://github.com/NixOS/nixpkgs/pull/214044 is just that the hack we use to fix it breaks with `ca-derivations`.

I believe this patch is incorrect; it would mean that the `disallowedReferences` check would *never* trigger, even when we want it to. The other ones that have already been merged should probably be reverted. I do not think the correct fix is to sprinkle a workaround like this in every package that uses `disallowedReferences` across the tree for the sake of an experimental feature with known issues; even if we were to do that, it would probably make more sense to just conditionalize `disallowedReferences` on CA derivations rather than making it non‐functional. We  should fix it at the source in Nix like @thufschmitt suggested in https://github.com/NixOS/nixpkgs/pull/214044#issuecomment-1413447043 or work around it at a lower level like @trofi’s https://github.com/NixOS/nixpkgs/pull/214044.
