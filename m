From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopls: build modernize and gofix binaries
Date: Wed, 18 Jun 2025 08:19:40 +0000
Message-ID: <388985.c2983185574@nixpkgs.nixlore.dev>
In-Reply-To: <388985@nixpkgs.nixlore.dev>
References: <388985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388985#issuecomment-2983185574
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > gotools is the correct package for those https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/go/gotools/package.nix
> 
> gopls is a separate Go module, these tools can't be built as part of gotools.

I am not sure I follow. As it is with this PR, `go fix` and `modernize` are both build in `gopls` **and** in `gotools`, resulting in collision if you want to install both. The `gotools` and `gopls` come from the same repository, so if it can build by one (`gopls`) it can build by the other.

@SuperSandro2000 @katexochen could we revert this change ? (or *filter` `gofix` and `modernizes` from `gotools` but it makes less sense to me).
