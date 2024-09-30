From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voicevox: init at 0.20.0
Date: Mon, 30 Sep 2024 20:54:31 +0000
Message-ID: <319403.c2384127635@nixpkgs.nixlore.dev>
In-Reply-To: <319403@nixpkgs.nixlore.dev>
References: <319403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319403#issuecomment-2384127635
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed some small changes.

One of them was changing stdenv.is* to stdenv.hostPlatform.is*

The other change was using `replaceVars` instead of `substituteAll`.
This change made me realize that `substituteAll` wasn't actually substituting `_7zz_path` and was leaving it as `@_7zz_path@`. `replaceVars` actually worked, because its implementation is just a wrapper for `substitute --replace-fail @key@ value`.
I changed the variable name to be less confusing, now both methods should work.
