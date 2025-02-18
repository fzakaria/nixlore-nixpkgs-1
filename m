From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Tue, 18 Feb 2025 14:54:20 +0000
Message-ID: <371541.c2665950832@nixpkgs.nixlore.dev>
In-Reply-To: <371541@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#issuecomment-2665950832
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > please drop the commit adding beancount3
> 
> Still there.

Do you mean to replace beancount v2 with beancount v3 in existing beancount package? The idea to add separate package for v3 was motivated by the fact that beancount v3 added new importers framework called `beangulp` that isn't backwards compatible with old one. As a result users updating to v3 would be forced to rewrite their importers.

Fava supports both beancount v2 and beancount v3. This way user can specify which version of beancount to use using overlay.
