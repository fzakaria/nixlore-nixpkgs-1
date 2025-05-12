From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: Support remote databases
Date: Mon, 12 May 2025 23:11:26 +0000
Message-ID: <368137.c2874418812@nixpkgs.nixlore.dev>
In-Reply-To: <368137@nixpkgs.nixlore.dev>
References: <368137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368137#issuecomment-2874418812
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just stumbled upon this during updates and I think that this might have unintentionally opened up network access in the default case of using sqlite. The `createLocally` option really means "create a local postgresql database". By default the database engine will be `sqlite`, which also does not require network access. So I think that the logic for the default setting should be something more like `config.settings.PAPERLESS_DBENGINE == "sqlite" || cfg.database.createLocally`.
