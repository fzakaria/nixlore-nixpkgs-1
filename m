From: "skvadrik" <skvadrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2c: 3.1 -> 4.0.1
Date: Sun, 19 Jan 2025 15:22:50 +0000
Message-ID: <357342.c2600907433@nixpkgs.nixlore.dev>
In-Reply-To: <357342@nixpkgs.nixlore.dev>
References: <357342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357342#issuecomment-2600907433
X-GitHub-Login: skvadrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /cc @skvadrik to keep me honest

Confirmed, it's [this change](https://github.com/skvadrik/re2c/commit/87a031fc85ad182a944193ad8579a8ae86912b1b) in re2c that enabled the warnings. They are all worth fixing, as they indicate potential bugs and security issues (especially `-Wundefined-control-flow` which is [documented here](http://re2c.org/manual/basics/warnings/warnings.html#detailed-warnings)). But if needed warnings can be disabled with `-Wno-...`. To verify my words you can run with the previous re2c version passing `-W` option, you should see the same warnings.
