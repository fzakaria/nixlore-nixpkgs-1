From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Sun, 26 Jan 2025 22:07:01 +0000
Message-ID: <355116.c2614609898@nixpkgs.nixlore.dev>
In-Reply-To: <355116@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#issuecomment-2614609898
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can get to the rest of them later,
But I do want to point out that in nix, under pretty much no circumstances should you change permissions of files in the nix store. The nix store is meant to be entirely read only no matter what. If an application expects to be able to write in the application folder, a different solution should be found(maybe we can configure the extension location, or figure out how to fix this upstream, since this is arguably a bug). It breaks reproducibility if applications can write to the nix store.

Sorry for half abandoning this btw, I got quite busy.
