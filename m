From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb_toolkit: run post-install script
Date: Thu, 12 Jun 2025 10:15:53 +0000
Message-ID: <413622.c2966020666@nixpkgs.nixlore.dev>
In-Reply-To: <413622@nixpkgs.nixlore.dev>
References: <413622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413622#issuecomment-2966020666
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just came to the same conclusion without bisecting ;)

It seems like after this change the `.so` file is now versioned. And the passthru test tries to load `timescaledb_toolkit.so` in `shared_preload_libraries`. It doesn't need to do so to pass the test, though.

Not sure whether loading this as a shared_preload_library ever made sense.
