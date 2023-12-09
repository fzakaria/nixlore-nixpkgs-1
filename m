From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: don't configure the database if `createDatabase == false`
Date: Sat, 09 Dec 2023 11:27:16 +0000
Message-ID: <268849.r1773680621@nixpkgs.nixlore.dev>
In-Reply-To: <268849@nixpkgs.nixlore.dev>
References: <268849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268849#pullrequestreview-1773680621
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, there was a discussion in the past on when to declare dependencies (because `requires` will cause problems when undefined services are listed in there): https://github.com/NixOS/nixpkgs/pull/237544

If you declare `createDatabase = false;`, I'd expect that the module leaves the entire task of configuring the database connection to me.

I think the correct fix is to add an assertion here that ensures that the system user is equal to the database user (and thus the PAM authentication used by `createDatabase = true;` will work again) and ask everybody who doesn't do that (system user == db user == db name) to configure it themselves.
