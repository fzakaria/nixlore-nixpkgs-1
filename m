From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: more accurate pandoc availability check
Date: Sat, 10 May 2025 06:36:01 +0000
Message-ID: <404599.c2868509505@nixpkgs.nixlore.dev>
In-Reply-To: <404599@nixpkgs.nixlore.dev>
References: <404599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404599#issuecomment-2868509505
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've convinced myself that an attribute on GHC is actually okay.  The problem with pkg.meta.available is that you want to know whether something is available in the context of your current stdenv, but it doesn't know which stdenv you care about because it's just an attribute on another package.  In this case however, what we care about is whether the bootstrap is available in the context of GHC's stdenv, so having it as an attribute on GHC (as opposed to directly on the bootstrap) is fine.
