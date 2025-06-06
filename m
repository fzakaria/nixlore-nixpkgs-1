From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: make db_path option writeable
Date: Fri, 06 Jun 2025 19:03:37 +0000
Message-ID: <407768.c2950271883@nixpkgs.nixlore.dev>
In-Reply-To: <407768@nixpkgs.nixlore.dev>
References: <407768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407768#issuecomment-2950271883
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on master, and changed the PR accordingly. This is probably the simplest way to implement moving of the DB, leaving it up to the end user.

Alternatively, the parent folder of the DB could be added automatically either as a `ReadWritePath`/as the `StateDirectory`, however this requires additional logic - for some reason I thought `lib.parentDirectory` or the like existed which would have made this simple, but as it is it would require an additional function to determine the parent directory - the `db_path` is specified as a path to the file, not the directory containing it.

Does a function like that make sense, or is there another, better way of doing it?
