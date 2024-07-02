From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spades: 3.15.5 -> 4.0.0
Date: Tue, 02 Jul 2024 15:46:52 +0000
Message-ID: <320502.c2203607560@nixpkgs.nixlore.dev>
In-Reply-To: <320502@nixpkgs.nixlore.dev>
References: <320502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320502#issuecomment-2203607560
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that redistributing dependencies is dirty...  they are numerous: https://github.com/ablab/spades/tree/next/ext/src

I tried to disable some, to replace them by dependencies to nix package but their Cmake files are not ok, and this leads to includes or libraries not found. My knowledge in cmake is probably not sufficient to find some solutions... and I already spent too much time on this. Sorry. So --> `broken = stdenv.hostPlatform.isMusl;` Maybe should I also add `broken = stdenv.hostPlatform.isStatic;` ?
