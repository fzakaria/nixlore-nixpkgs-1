From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: set sourceProvenance for bootstrap binary
Date: Sun, 31 Dec 2023 15:35:04 +0000
Message-ID: <275214.c1872976916@nixpkgs.nixlore.dev>
In-Reply-To: <275214@nixpkgs.nixlore.dev>
References: <275214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275214#issuecomment-1872976916
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps. Really I'd like more peoples' thoughts on this.

minimal-bootstrap still won't be zero-binary though will it? And as long as it isn't there will still be an argument that it should be marked as non-source.

My thinking for mechanisms to handle bootstrap packages would be to have a wrapper function of some sort (`forBootstrap` ?) that would override-away the wrapped derivation's `sourceProvenance` and possibly also attempt some assertions that the package isn't being referenced in the output (impossible to make this bulletproof obviously).
