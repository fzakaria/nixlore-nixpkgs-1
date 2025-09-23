From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Tue, 23 Sep 2025 06:43:01 +0000
Message-ID: <421125.c3322632227@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3322632227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am very sceptical that just adding computed values to meta based on already available information is worth it. In effect, the change presented here could be replaced by a lib.guessPackageUrl function. There is also no way to distinguish between manually entered or confirmed pUrls and automatically inferred ones.

meta.mainProgramm is also a computed value and overwritten on demand.

Even if we moved this to a lib function, we
would still need to maintain some meta attributes to overwrite some information. This could result in a very similar structure which is just blank by default and is only populated by using the lib function. Not sure if this would be a net positive change.
