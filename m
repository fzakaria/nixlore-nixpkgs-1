From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: fix darwin SDK lookup
Date: Tue, 28 Jan 2025 01:26:19 +0000
Message-ID: <376427.c2617423319@nixpkgs.nixlore.dev>
In-Reply-To: <376427@nixpkgs.nixlore.dev>
References: <376427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376427#issuecomment-2617423319
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This fixes the ghostty on darwin incident see here for context: #369788
> 
> This has absolutely nothing to do with that.

Yes this does because `pkgs/apple-sdk`  and `zig-objc` uses `getSdk` under the hood to get the apple sdk needed for ghostty on macos and we had the problem were ghostty at the end of the day was wrapping the dmg because we couldn't build on darwin this is where this pr solves the problem by fixing fetching apple sdks which makes it possible to build ghostty for source.
