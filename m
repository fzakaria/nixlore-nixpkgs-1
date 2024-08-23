From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.matrix-nio: permit insecure Olm during check phase
Date: Fri, 23 Aug 2024 06:25:23 +0000
Message-ID: <336694.c2306378466@nixpkgs.nixlore.dev>
In-Reply-To: <336694@nixpkgs.nixlore.dev>
References: <336694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336694#issuecomment-2306378466
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I think instead of `olm = lib.findFirst (p: p.pname == "olm") null pythonPackage.buildInputs` it should be fine to just say `pkgs.olm`? I guess that would make overlaying `python-olm` with `python-olm.override { olm = …; }` weird, but if we’re worried about that case we should just add, say, `passthru = { inherit olm; }` to `python-olm`.

Anyway I lean toward just disabling the checks.
