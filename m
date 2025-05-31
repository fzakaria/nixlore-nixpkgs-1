From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] treewide: avoid using finalAttrs.pname
Date: Sat, 31 May 2025 02:59:36 +0000
Message-ID: <387725.c2924073216@nixpkgs.nixlore.dev>
In-Reply-To: <387725@nixpkgs.nixlore.dev>
References: <387725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387725#issuecomment-2924073216
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you may want to `pkg.overrideAttrs (old: { env.ENABLE_FOO = "1"; pname = old.pname + "-with-foo"; })`, but if pname is used in say the `repo` field of a git fetcher or as the `meta.mainProgram` then this override will silently break the FOD or make `lib.getExe` incorrect. There is rarely a correct use of `pname` instead of hardcoding the correct string in multiple places
