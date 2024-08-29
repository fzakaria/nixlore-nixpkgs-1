From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-info: fix build
Date: Thu, 29 Aug 2024 13:34:03 +0000
Message-ID: <338155.c2317675894@nixpkgs.nixlore.dev>
In-Reply-To: <338155@nixpkgs.nixlore.dev>
References: <338155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338155#issuecomment-2317675894
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The underlying problem here is that upstream has set `#![deny(warnings)]`, which doesn't make sense for anybody apart from upstream who might be using a different compiler.  `RUSTFLAGS  = "-A warnings"` might work, otherwise a small patch or `substitutInPlace` to remove that line.  Otherwise this is liable to break again with a future compiler upgrade.
