From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: add linux plartform, 0.47.10 -> 0.54.3
Date: Wed, 04 Sep 2024 15:44:44 +0000
Message-ID: <338533.c2329414750@nixpkgs.nixlore.dev>
In-Reply-To: <338533@nixpkgs.nixlore.dev>
References: <338533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338533#issuecomment-2329414750
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. The error for x86_64-linux is different:

    {{storeDir}}/bin/swiftformat: cannot execute: required file not found

When this derivation is run under Linux, the binary is named `swiftformat_linux`, not `swiftformat`. I think we should probably rename `swiftformat_linux` to `swiftformat` after unzipping when the user is on Linux.
