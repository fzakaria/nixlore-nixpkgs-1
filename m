From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: refresh collation version before creating database
Date: Tue, 18 Jun 2024 21:13:01 +0000
Message-ID: <320323.c2176983414@nixpkgs.nixlore.dev>
In-Reply-To: <320323@nixpkgs.nixlore.dev>
References: <320323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320323#issuecomment-2176983414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this change, we are leaving databases in a broken state, unable to even start if a new database is in ensureDatabase specified and glibc/icu got ever updated while postgres did the initial start.

Doing a REINDEX is safe it just can take a good amount of time when the database is big.
