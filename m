From: "ozkutuk" <ozkutuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.migrant-{core,sqlite-simple,hdbc,postgresql-simple}: unbreak
Date: Fri, 16 May 2025 12:45:20 +0000
Message-ID: <407430.c2886621886@nixpkgs.nixlore.dev>
In-Reply-To: <407430@nixpkgs.nixlore.dev>
References: <407430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407430#issuecomment-2886621886
X-GitHub-Login: ozkutuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting a test failure with migrant-postgresql-simple

@sternenseemann hmm, right. Looks like `postgresqlTestHook` provides a single database which it expects the tests to use, whereas `migrant-postgresql-simple` itself tries to create a new database (with a random name) for each test case in the suite. I don't think it is feasible to patch this on the Nix side here, and for the sake of unbreaking the package I propose `dontCheck`ing it. Sounds good?
