From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesen: 2.0.0-unstable-2024-12-25 -> 2.0.0-unstable-2025-04-01
Date: Sat, 19 Apr 2025 06:25:29 +0000
Message-ID: <383102.c2816567191@nixpkgs.nixlore.dev>
In-Reply-To: <383102@nixpkgs.nixlore.dev>
References: <383102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383102#issuecomment-2816567191
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Oh yeah sorry, i totally broke that one. Can be fixed by just adding `libX11` to `buildInputs`
> 
> Was this change intentional? Is there a situation where we don't want to have libX11 headers?

The problem was, SDL{,2} propagated `libX11` - for a semi-private interface that was listed in `/include` but not actually meant to be used directly. We came to the conclusion that any program specifically using those semi-private components should explicitly link libX11 itself. So yes, the change was intended, though i did try to fix those packages that depended on SDL{,2}
