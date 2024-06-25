From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud28 notify_push Failed to connect to database
Date: Tue, 25 Jun 2024 23:26:22 +0000
Message-ID: <310335.c2190195951@nixpkgs.nixlore.dev>
In-Reply-To: <310335@nixpkgs.nixlore.dev>
References: <310335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310335#issuecomment-2190195951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Access denied for user 'nextcloud'@'localhost'

Thats your problem, notify_push can't connect to your database. First of all I would try to use 127.0.0.1 instead of localhost as that could also resolve to ipv6. Also try using socket authentication.

I myself only ever tested the module with postgres and socket authentication.
