From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.crate: 1.0.1 -> 2.0.0
Date: Mon, 03 Feb 2025 13:28:27 +0000
Message-ID: <379085.c2631008880@nixpkgs.nixlore.dev>
In-Reply-To: <379085@nixpkgs.nixlore.dev>
References: <379085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379085#issuecomment-2631008880
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the dependent `python312Packages.agate-sql` fails with:

`FAILED tests/test_agatesql.py::TestSQL::test_to_sql_create_statement_with_dialects - sqlalchemy.exc.NoSuchModuleError: Can't load plugin: sqlalchemy.dialects:crate`

Seems the SQLAlchemy plugin now lives in https://github.com/crate/sqlalchemy-cratedb, not yet packaged in nixpkgs.
(agate-sql upstream also did not update their test configuration yet.)
