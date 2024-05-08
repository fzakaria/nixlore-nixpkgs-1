From: "binarious" <binarious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nodePackages.pnpm: 8.15.5 -> 9.1.0
Date: Wed, 08 May 2024 14:17:37 +0000
Message-ID: <305026.c2100693974@nixpkgs.nixlore.dev>
In-Reply-To: <305026@nixpkgs.nixlore.dev>
References: <305026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305026#issuecomment-2100693974
X-GitHub-Login: binarious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mikroskeem 
> pnpm 9.0.6 is now available, should update this PR to that?

Updated to 9.1.0, but since we seem to be blocked by depending packages, this game could continue for quite some time.

@wereHamster 
> Do you think it's worth it having both v8 and v9 major versions in nixpkgs? I think it may take a while for those (broken) packages to get updated to v9.

Sounds like a solution to the situation, but I don't know how to do it. This is my first contribution.

@SuperSandro2000 
> If we can just ignore the version mismatch and things still build, i am all for that.

This could help, but I don't know where to configure it for the global build environment: https://github.com/pnpm/pnpm/issues/7956#issuecomment-2063510536
Or shall I just add this flag to places like https://github.com/NixOS/nixpkgs/blob/6e4f497bfbff17c3c5c93e9cf89ffaa62025d4ef/pkgs/by-name/ki/kiwitalk/package.nix#L54?

Edit: I just did that. Let's see how that works out.
Edit 2: Will need to fix the outputHashes.

@ofborg build nodePackages.pnpm
