From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sat, 17 May 2025 11:53:08 +0000
Message-ID: <404027.r2848254202@nixpkgs.nixlore.dev>
In-Reply-To: <404027@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#pullrequestreview-2848254202
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice progress! Now, that it builds - let's reduce the code to the minimum required.

After addressing all the comments, also don't forget to remove then-unused arguments from the argument list.

---

I removed `doxygen` entirely, because it doesn't seem to make a different for the output of the package anyway.

Also, we have a lot of cmake warnings, that it can't find `pg_regress` - maybe we can look into that and try to fix it, enabling us to run all those tests?
