From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: disable building documentation when perlSupport is false
Date: Sat, 19 Apr 2025 05:10:57 +0000
Message-ID: <399824.c2816541605@nixpkgs.nixlore.dev>
In-Reply-To: <399824@nixpkgs.nixlore.dev>
References: <399824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399824#issuecomment-2816541605
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

losing docs for something like git seems like a pretty big deal. what do you think of this alternative which keeps docs: <https://github.com/NixOS/nixpkgs/pull/399955>?
```diff
-      make -C Documentation "''${flagsArray[@]}"
+      make -C Documentation PERL_PATH=${lib.getExe buildPackages.perlPackages.perl} "''${flagsArray[@]}"
```
