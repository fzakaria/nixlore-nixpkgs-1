From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuarocksPackage: remove rockspecDir
Date: Sun, 11 Feb 2024 14:08:15 +0000
Message-ID: <288036.c1937765063@nixpkgs.nixlore.dev>
In-Reply-To: <288036@nixpkgs.nixlore.dev>
References: <288036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288036#issuecomment-1937765063
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because buildLuarocksPackage accepts `...` args, it wont trigger eval failures but this may break out of tree packages where the build can't find the rockspec anymore. Specifry the path via `knownRockspec` then.
