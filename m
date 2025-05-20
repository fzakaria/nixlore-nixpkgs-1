From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Tue, 20 May 2025 19:10:46 +0000
Message-ID: <407920.c2895525527@nixpkgs.nixlore.dev>
In-Reply-To: <407920@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#issuecomment-2895525527
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: This is a fix, that should allow omnigres to only require the first line about pg_config. However, it currently still breaks the otherwise succeeding build in that PR with, what I suspect, an upstream bug in their cmake files. I still think we should do this, because it's the correct thing to do.

Since #404027 is now merged, we'll need to figure out the build failure here. `postgresqlPackages.omnigres` now fails with a lot of these:

```
CMake Error at cmake/PostgreSQLExtension.cmake:234 (file):
  file COPY cannot make directory
  "/build/source/build/pg-share/timezonesets": File exists.
Call Stack (most recent call first):
  extensions/omni_worker/CMakeLists.txt:22 (add_postgresql_extension)
```

@yrashk could you have a look at this? To me, this seems like the build system might be at fault.
