From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb_toolkit: run post-install script
Date: Sat, 07 Jun 2025 13:18:57 +0000
Message-ID: <413622.c2952486004@nixpkgs.nixlore.dev>
In-Reply-To: <413622@nixpkgs.nixlore.dev>
References: <413622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413622#issuecomment-2952486004
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please rebase to trigger the flaky CI again and change the commit's prefix according to the PR title change I made. This will make ofborg pick up the right package to build and test.

A general question: Is this post-install script to generate the migration script a timescaledb_toolkit specific thing - or is this something that all cargo-pgrx extensions need to do? If the latter, we need to change it in `buildPgrxExtension` instead. Edit: Ah, I was looking in the wrong repo. I found `tools/post-install` in the timescaledb_toolkit repo now, so it is indeed specific to that.
