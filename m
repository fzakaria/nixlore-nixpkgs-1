From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Fri, 01 Nov 2024 20:09:45 +0000
Message-ID: <294504.c2452520183@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2452520183
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 thank you for showing interest in this
here is repo to reproduce the issue 
https://github.com/kirillrdy/pg_regression/blob/main/regres.nix 
I've included sql file so you should be able to just clone and `nix-build regres.nix`

base commit is 77977286d80c9bfb77cbf80989d41c59d66dccf8, and commit without structured attrs is https://github.com/kirillrdy/nixpkgs/commit/5afb38a6b83419796f8cd57e18383c8dcd42d576   I had to comment out outputChecks.lib as well because it doesn't eval, but if you comment out just outputChecks.lib the regression is still there
