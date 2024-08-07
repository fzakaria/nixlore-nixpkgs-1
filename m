From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: drop superfluos git-http-backend
Date: Wed, 07 Aug 2024 16:38:31 +0000
Message-ID: <332977.c2273879403@nixpkgs.nixlore.dev>
In-Reply-To: <332977@nixpkgs.nixlore.dev>
References: <332977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332977#issuecomment-2273879403
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Pedro Lara Campos (2024-08-07 18:06:40)
> NGINX returns 500 with it, 200 without it, no logs are added to error's logs,
> just the basic to access' logs.

Maybe the logs of the corresponding fcgiwrap service can be more helpful.

> One note: This is a regression. In my shell's history, I can see that I did
> clone stuff from my git when I first deployed it in 2024-03-07. Haven't cloned
> since then, so I don't know when the regression started.

Cgit and the `git-http-backend` were previously running as root.
(This has been fixed on master last month and will soon be fixed on stable.)

This hints at a permission issue that wasn't previously visible.
`git-http-backend` is stricter than cgit's internal backend regarding
ownership and permissions.
