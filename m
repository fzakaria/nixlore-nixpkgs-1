From: "ArchercatNEO" <ArchercatNEO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {python313Packages.pyliblo,raysession}: drop
Date: Sat, 21 Jun 2025 07:49:29 +0000
Message-ID: <418499.c2993444160@nixpkgs.nixlore.dev>
In-Reply-To: <418499@nixpkgs.nixlore.dev>
References: <418499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418499#issuecomment-2993444160
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The primary reason to drop raysession is because pyliblo is unmaintained and raysession depends on pyliblo.

We can pin raysession but that wouldn't fix pyliblo's compilation failure, we would also need to pin pyliblo which would prevent raysession from ever becoming unpinned from python 3.12. Dropping pyliblo is just the faster solution, we can package the fork *and* pin raysession but I don't see the value in pinning both pyliblo and raysession.
