From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: 15 -> 16 for 24.11+
Date: Sun, 04 Aug 2024 06:51:36 +0000
Message-ID: <329611.c2267373158@nixpkgs.nixlore.dev>
In-Reply-To: <329611@nixpkgs.nixlore.dev>
References: <329611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329611#issuecomment-2267373158
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has broken unixODBCDrivers.psql, which is a dependency of qtbase.

But I've also discovered we have a package called psqlodbc, which appears to be the same thing with a different backend, but at a more recent version.  I wonder if the right thing to do here is to unify those two packages with an overridable backend, so both get updated at the same time?
