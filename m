From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: refresh collation version before creating database
Date: Tue, 18 Jun 2024 20:42:44 +0000
Message-ID: <320323.c2176937374@nixpkgs.nixlore.dev>
In-Reply-To: <320323@nixpkgs.nixlore.dev>
References: <320323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320323#issuecomment-2176937374
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just checked: template1 contains a lot of relations and indexes for the catalogs

Oh good point.

The thing is, to properly resolve the issue, postgresql suggests a REINDEX and this shouldn't be done unconditionally here. Also, we shouldn't ignore upstream's suggestions.

There is a need for better state management, but this is not the way to go.

Closing.
