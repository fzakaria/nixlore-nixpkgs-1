From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Sun, 25 Feb 2024 18:50:28 +0000
Message-ID: <281192.c1963027425@nixpkgs.nixlore.dev>
In-Reply-To: <281192@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#issuecomment-1963027425
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it should be ready now :) :crossed_fingers: 

Changes I've made:
- Check extension version in the tests
- Properly pinned clang 16 by setting an env variable in `preBuild`
- Changed env variable name in patch 0001 to `C_CRATE_EXTRA_CLANG_ARGS` to avoid conflict with `rustPlatform.bindgenHook`
- Replaced use of `sed` with `substituteInPlace` as per the review
- Included the upgrade SQL scripts (thanks @PhilippWoelfel !)
- Updated package description as per upstream

Since I'm force pushing, here's the diff: https://bin.diogotc.com/xuzecylyju.diff
