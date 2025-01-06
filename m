From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mono: fix build on gcc 14
Date: Mon, 06 Jan 2025 14:54:51 +0000
Message-ID: <370711.c2573279408@nixpkgs.nixlore.dev>
In-Reply-To: <370711@nixpkgs.nixlore.dev>
References: <370711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370711#issuecomment-2573279408
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There’s no in‐tree users of `mono5` and all users of `mono4` are downstream of `dbus-sharp`. I’d be surprised if `dbus-sharp` doesn’t build with a newer Mono, since apparently we have an *older* version that’s using the current one, but even if it doesn’t the only leaf casualty would be `sparkleshare`, [which is dead](https://github.com/hbons/SparkleShare/issues/2006). I think those old Mono versions can be dropped without penalty.
