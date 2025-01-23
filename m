From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clazy: fix darwin builds
Date: Thu, 23 Jan 2025 08:21:34 +0000
Message-ID: <366479.c2609136083@nixpkgs.nixlore.dev>
In-Reply-To: <366479@nixpkgs.nixlore.dev>
References: <366479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366479#issuecomment-2609136083
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > however, I noticed the checkphase was failing due to lack of awk/dirname/head, so I added toybox and gawk to the path, seems to build fine here on arm64 darwin.
> 
> If these are only needed during `checkPhase`, couldn't they go into `nativeCheckInputs` instead? I'm not worried too much about closure size because it's dominated by Clang anyway, but it seems like a quick and simple change.

I tested and I couldn't get that to work (still didn't find the commands), but I replaced toybox with coreutils.
