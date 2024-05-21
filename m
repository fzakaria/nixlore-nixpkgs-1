From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoconf-archive: Fix build on FreeBSD
Date: Tue, 21 May 2024 10:20:11 +0000
Message-ID: <311760.c2122287845@nixpkgs.nixlore.dev>
In-Reply-To: <311760@nixpkgs.nixlore.dev>
References: <311760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311760#issuecomment-2122287845
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a hook sounds okay, but it shouldn't be a default stdenv hook, because that'd be next to impossible to remove later.  We can add it as an input to the 17 packages that need it, and then phase it out as their configure scripts are updated.
