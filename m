From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/healthchecks: add configurePostgres option
Date: Thu, 06 Mar 2025 01:59:23 +0000
Message-ID: <386877.c2702531610@nixpkgs.nixlore.dev>
In-Reply-To: <386877@nixpkgs.nixlore.dev>
References: <386877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386877#issuecomment-2702531610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there seems to be only exactly 1 other usage of the same configurePostgresql pattern in all of nixpkgs (weblate).

There are many but they are named very inconsistently. Another popular name is database.createLocally.

> Also didn't find any instances of configure$OtherPopularDB (mysql, mariadb, sqlite).

MySQL and mariadb are the same config wise and sqlite requires no config, touch and you are done and applications can manage that all on their own.

I think some PHP applications have a mariadb option because that is all their support but NixOS is a postgres shop, so that is the most common.

> This, together with the fact that this PR minus its new option is very simple config without any logic besides the feature flag, makes me believe that this should best live in documentation and/or down stream.

Most systemd units are also just config with not to many options but that makes it so great: flip it on and be done, it just worksy nothing to configure. Putting such options into the doc is not great because then people need to copy paste code which might change over time slightly.

Another common service that often has nothing to configure is redis unless you have pretty specific needs about it like a remote deployment or other specific settings were it is easier to just set up everything on your own.
